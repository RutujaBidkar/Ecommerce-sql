# ETL Transactions to Data Warehouse using SSIS & SSAS



## 📌 Project Overview

This project demonstrates the design and implementation of a complete ETL (Extract, Transform, Load) pipeline using **SQL Server Integration Services (SSIS)**. The solution extracts car sales transaction data from multiple cities (Chicago, San Francisco and New York), loads it into a dedicated **SQL Server Data Warehouse**, and exposes it through a **SQL Server Analysis Services (SSAS)** OLAP cube for reporting and analytics.

The project follows a dimensional modeling approach and creates Fact and Dimension tables (Star Schema) to support Business Intelligence and dashboarding solutions.

<!-- VERIFY: New York source type (files / Excel?) and whether the data comes from a tutorial dataset. -->

## 🏗️ Data Warehouse Architecture

```
Chicago ────────────┐
San Francisco ──────┼─► Staging ─► Update Dimensions ─► Load Fact Table ─► SSAS Cube ─► Analysis
New York (loop) ────┘   (truncate     (SQL task)           (SQL task)      (Transactions_Cube)
                         & load)
```

![Star Schema](images/star-schema.png)

## 🎯 Objectives

* Extract transaction data from multiple city sources.
* Transform and clean data using SSIS Data Flow Tasks.
* Load data into a centralized Data Warehouse using truncate-and-load staging.
* Implement a Star Schema for analytical reporting.
* Build an SSAS OLAP cube for fast slice-and-dice analysis.
* Enable efficient Business Intelligence and dashboard creation.

## ⚙️ Technologies Used

* SQL Server
* SQL Server Integration Services (SSIS)
* SQL Server Analysis Services (SSAS)
* SQL Server Management Studio (SSMS)
* Visual Studio / SQL Server Data Tools (SSDT)

## 📊 Data Warehouse Design

### Fact Table

**Transactions Fact Table**

Stores the key sales metrics and the foreign keys to every dimension:

* CarID
* CustomerId
* SalesmanId
* SalesPlaceID
* PaymentMethodID
* NewOrUsedID
* SalesDateID
* SalesHourID
* Price
* Amount

<!-- VERIFY: exact fact table name (currently spelled "Trasactions_facts..." in the project) and any extra columns. -->

### Dimension Tables

**Cars** – Vehicle details.

**Customers** – Customer information.

**Salesmen** – Salesperson information.

**SalesPlaces** – City / showroom where the sale happened.

**PaymentMethod** – How the customer paid.

**NewOrUsed** – Whether the vehicle was new or used.

**SalesDate** – Date attributes of the sale.

**SalesHour** – Time-of-day ranges (RangeHour, HourFrom, HourTo, Hour).

## 🔄 ETL Process Flow

### 1. Extract

* Extract transaction data from the Chicago, San Francisco and New York sources.
* Truncate each staging table before loading so re-runs never create duplicates.
* Load the New York data inside a Foreach Loop container.

### 2. Transform

* Clean and validate source data.
* Handle null values and inconsistencies.
* Convert data types where required.
* Look up dimension keys for the fact table.

### 3. Load

* Update dimension tables first.
* Load the fact table after dimension population.
* Maintain referential integrity within the warehouse.

## 🧊 SSAS OLAP Cube

| Object | Name |
|---|---|
| Data Source | `Transactions_ds` |
| Data Source View | `Transactions_dsv` |
| Cube | `Transactions_Cube` |
| Dimensions | Cars, Customers, New Or Used, Payment Method, Sales Date, Sales Hour, Salesmen, Sales Places |
| Measures | Price, Amount |

The cube allows slicing sales by city, date, hour range, payment method and car condition.

## 📂 Project Structure

```
ETL-Transactions-Data-Warehouse/
│
├── images/
│   ├── project-card.png
│   └── star-schema.png
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_update_dimensions.sql
│   ├── 03_insert_fact.sql
│   └── 04_sample_queries.sql
│
├── ssis/
│   └── Package.dtsx and solution files
│
├── ssas/
│   └── Transactions_cubes project
│
├── Documentation.pdf
│
└── README.md
```

## 🚀 Setup Instructions

### Prerequisites

Before running the project, install:

* SQL Server
* SQL Server Management Studio (SSMS)
* SQL Server Integration Services (SSIS)
* SQL Server Analysis Services (SSAS)
* SQL Server Data Tools (SSDT) / Visual Studio


Detailed project documentation is available in:

```
Documentation.pdf
```

The document contains:

* Data Warehouse Design
* ETL Workflow
* Database Schema


## 👩‍💻 Author

**Rutuja Bidkar**
SQL Developer | SQL Server | T-SQL | SSIS/ETL | Stored Procedures

📧 Email: your-email@example.com
🔗 LinkedIn: https://www.linkedin.com/in/rutujadbidkar1650/
🌐 GitHub: https://github.com/RutujaBidkar
