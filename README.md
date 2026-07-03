# Vehicle Service Tracking System 🚗🛠️

A robust, enterprise-grade backend REST API architecture designed for automotive service centers, repair shops, and garage workflows. This system streamlines the tracking of vehicles, active maintenance records, mechanic assignments, inventory part logs, and automated invoicing.

Built entirely using the **Java Spring Boot** framework and backed by **Microsoft SQL Server (MSSQL)**.

## 🚀 Key Features

* **Vehicle & Customer Management:** Secure tracking of vehicle ownership history, technical specifications, and customer profiles.
* **Service Record Lifecycle:** Monitor repairs from intake to diagnosis, parts replacement, and final quality control.
* **Mechanic & Staff Allocation:** Assign dedicated mechanics to specific work orders based on specialization and availability.
* **Inventory & Part Logistics:** Track spare parts stock levels, associate parts used with specific maintenance tasks, and calculate costs dynamically.
* **Automated Billing & Invoices:** Generates dynamic breakdowns of labor costs, parts utilized, and final taxes into comprehensive invoices.

## 🛠️ Tech Stack & Architecture

* **Backend Framework:** Java 17+ & Spring Boot 3.x
* **Data Access & ORM:** Spring Data JPA / Hibernate
* **Database Engine:** Microsoft SQL Server (MSSQL)
* **Build Tool:** Maven / Gradle *(Update based on your project)*
* **Architecture Style:** Layered Monolith (Controller -> Service -> Repository -> Model)

## 📂 Database Schema & Layer Structure

The project maps complex relational data structures utilizing modern database rules:
* **Models:** Entites utilizing JPA annotations (`@Entity`, `@Table`, `@ManyToOne`, `@OneToMany`) to build physical relational mappings.
* **Repositories:** Extends `JpaRepository` for native SQL Server abstraction and optimization.
* **Controllers:** Standardized `@RestController` endpoints outputting structured JSON responses.

```text
├── src/main/java/com/project/vehicleservice/
│   ├── controllers/ # REST API endpoints exposing resources
│   ├── services/    # Business logic, cost calculations, and rules
│   ├── repositories/# Spring Data JPA database interfaces
│   └── models/      # JPA entities (Customer, Vehicle, ServiceRecord, Part, Invoice)
└── src/main/resources/
    └── application.properties # SQL Server JDBC config and Hibernate logs
