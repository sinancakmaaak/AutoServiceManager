USE msdb;
GO

--------------------------------------------------------------------------
-- A) Önce var olan Job & Schedule’ları temizleyelim
--------------------------------------------------------------------------
-- 1. Eski job’ları sil
IF EXISTS (SELECT 1 FROM dbo.sysjobs WHERE name=N'Daily_VM_Backup')
  EXEC dbo.sp_delete_job @job_name=N'Daily_VM_Backup';
IF EXISTS (SELECT 1 FROM dbo.sysjobs WHERE name=N'Archive_Old_Requests')
  EXEC dbo.sp_delete_job @job_name=N'Archive_Old_Requests';
IF EXISTS (SELECT 1 FROM dbo.sysjobs WHERE name=N'Export_Orders_To_CSV')
  EXEC dbo.sp_delete_job @job_name=N'Export_Orders_To_CSV';
GO

-- 2. Eski schedule’ları sil
DECLARE @schedules NVARCHAR(1000) = N'Daily_VM_Backup_Schedule;Archive_Old_Requests_Schedule;Export_Orders_Schedule';
;WITH S(N) AS (
  SELECT value FROM STRING_SPLIT(@schedules, ';')
)
SELECT
  'EXEC sp_delete_schedule @schedule_name = N''' + N + ''';'
FROM S
WHERE EXISTS(SELECT 1 FROM dbo.sysschedules WHERE name = S.N)
;
-- Kendi sonucunuzdaki EXEC satırlarını kopyalayıp çalıştırın, ardından GO koyun.

--------------------------------------------------------------------------
-- B) Temiz slate: Şimdi Job & Schedule’ları yeniden yaratıyoruz
--------------------------------------------------------------------------
-- 1) Daily Full Backup
EXEC sp_add_job 
  @job_name = N'Daily_VM_Backup', @enabled=1, @owner_login_name=N'sa';

EXEC sp_add_schedule
  @schedule_name        = N'Daily_VM_Backup_Schedule',
  @enabled              = 1,
  @freq_type            = 4,    -- DAILY
  @freq_interval        = 1,    -- every 1 day
  @freq_recurrence_factor = 1,  -- required
  @active_start_time    = 020000; -- 02:00:00

EXEC sp_attach_schedule 
  @job_name      = N'Daily_VM_Backup',
  @schedule_name = N'Daily_VM_Backup_Schedule';

EXEC sp_add_jobstep
  @job_name    = N'Daily_VM_Backup',
  @step_name   = N'Full Backup',
  @subsystem   = N'TSQL',
  @command     = N'BACKUP DATABASE [VehicleMaintenance] TO DISK=N''C:\SQLBackups\VM_full.bak'' WITH INIT;';

EXEC sp_add_jobserver
  @job_name    = N'Daily_VM_Backup',
  @server_name = @@SERVERNAME;
GO

-- 2) Monthly Archive Old Requests
EXEC sp_add_job 
  @job_name = N'Archive_Old_Requests', @enabled=1, @owner_login_name=N'sa';

EXEC sp_add_schedule
  @schedule_name         = N'Archive_Old_Requests_Schedule',
  @enabled               = 1,
  @freq_type             = 16,   -- MONTHLY
  @freq_interval         = 1,    -- every 1 month
  @freq_recurrence_factor = 1,   -- required (1st day)
  @active_start_time     = 010000; -- 01:00:00

EXEC sp_attach_schedule 
  @job_name      = N'Archive_Old_Requests',
  @schedule_name = N'Archive_Old_Requests_Schedule';

EXEC sp_add_jobstep
  @job_name   = N'Archive_Old_Requests',
  @step_name  = N'Archive Step',
  @subsystem  = N'TSQL',
  @command    = N'
    INSERT INTO VehicleMaintenance.archive.ServiceRequestsArchive
      SELECT * FROM VehicleMaintenance.app.ServiceRequests
      WHERE RequestDate < DATEADD(YEAR,-1,GETDATE());
    DELETE FROM VehicleMaintenance.app.ServiceRequests
      WHERE RequestDate < DATEADD(YEAR,-1,GETDATE());
  ';

EXEC sp_add_jobserver
  @job_name    = N'Archive_Old_Requests',
  @server_name = @@SERVERNAME;
GO

-- 3) Weekly Export Orders to CSV
EXEC sp_add_job 
  @job_name = N'Export_Orders_To_CSV', @enabled=1, @owner_login_name=N'sa';

EXEC sp_add_schedule
  @schedule_name         = N'Export_Orders_Schedule',
  @enabled               = 1,
  @freq_type             = 8,    -- WEEKLY
  @freq_interval         = 1,    -- every week
  @freq_recurrence_factor = 1,   -- required
  @active_start_time     = 030000;-- 03:00:00

EXEC sp_attach_schedule 
  @job_name      = N'Export_Orders_To_CSV',
  @schedule_name = N'Export_Orders_Schedule';

EXEC sp_add_jobstep
  @job_name   = N'Export_Orders_To_CSV',
  @step_name  = N'Export CSV',
  @subsystem  = N'CmdExec',
  @command    = N'bcp "SELECT * FROM VehicleMaintenance.app.ServiceOrders" queryout "C:\Exports\orders.csv" -c -T -S .\DEV2022';

EXEC sp_add_jobserver
  @job_name    = N'Export_Orders_To_CSV',
  @server_name = @@SERVERNAME;
GO
