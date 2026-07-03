-- Diyelim vw_ServiceHistory sorgusunda OrderDate ve Mechanic’i sıkça sorguluyorsunuz:
CREATE NONCLUSTERED INDEX IX_ServiceHistory_Covering
  ON app.ServiceOrders(OrderDate)
  INCLUDE(MechanicID, TotalCost);


  -- “New” statüdeki talepleri hızlı çekmek için:
CREATE NONCLUSTERED INDEX IX_Requests_New
  ON app.ServiceRequests(RequestDate)
  WHERE Status = 'New';
