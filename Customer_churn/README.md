# 🏥 Healthcare Data Warehouse Development & Analytics Using Snowflake and dbt

**Transforming raw hospital billing data into structured, analytics-ready data using Snowflake and dbt.**

## 📌 Project Overview

Healthcare organizations generate large volumes of billing and operational data. Managing this data efficiently and transforming it into meaningful insights is essential for understanding hospital revenue, patient visits, service utilization, and payment performance.

This project focuses on building an end-to-end **Healthcare Data Warehouse and ELT Pipeline** using Snowflake and dbt.

The solution transforms raw hospital billing records into structured data models using incremental processing, data transformations, surrogate key generation, and dimensional modelling. The resulting warehouse supports analytical queries and business-level insights into hospital billing operations.

## 🎯 Project Objectives

- Build an end-to-end ELT pipeline using Snowflake and dbt.
- Implement incremental data loading to process newly arriving records efficiently.
- Apply data cleaning, standardization, and transformation techniques.
- Generate surrogate keys for dimensional modelling.
- Design a Star Schema for analytical workloads.
- Analyze hospital billing, revenue, patient visits, and payment patterns.

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Snowflake | Cloud Data Warehouse |
| dbt Core | Data Transformation and Modelling |
| SQL | Data Processing and Analytics |
| Jinja | Dynamic SQL and dbt Configurations |
| dbt_utils | Surrogate Key Generation |
| Git & GitHub | Version Control |

## 🏗️ Data Architecture

The project follows an ELT architecture, leveraging Snowflake for data storage and processing and dbt for transformation and modelling.

```text
       RAW HOSPITAL BILLING DATA
                  |
                  ▼
       SNOWFLAKE DATA WAREHOUSE
                  |
                  ▼
           RAW / BRONZE LAYER
                  |
                  ▼
          DBT STAGING LAYER
       - Column standardization
       - Data type conversions
       - Data cleaning
       - Incremental processing
                  |
                  ▼
        DBT INTERMEDIATE LAYER
       - Business transformations
       - Surrogate key generation
       - Data preparation
                  |
                  ▼
            MARTS LAYER
                  |
             STAR SCHEMA
                  |
          ┌───────┴────────┐
          ▼                ▼
     DIMENSION TABLES   FACT TABLE
          |                |
          └───────┬────────┘
                  |
                  ▼
          ANALYTICAL QUERIES
```

## 📂 Dataset Description

The project uses hospital billing data containing patient, visit, doctor, department, service, hospital, and payment information.

**Key dataset attributes:**

| Category | Columns |
|---|---|
| Billing | bill_id, total_amount, insurance_amount |
| Patient | patient_id, patient_gender, patient_age |
| Visit | visit_id, visit_date, visit_type |
| Department | department, doctor_name |
| Services | service_category, service_name |
| Hospital | hospital_branch, city, region |
| Payment | payer_type, payment_status |
| Financial | quantity, unit_price |

## ⚙️ Data Engineering Implementation

### 1. Incremental Data Processing

Implemented dbt incremental models using the **MERGE strategy** to process new and updated billing records.

Key implementations:
- Configured `materialized='incremental'`.
- Used `bill_id` as the unique key.
- Implemented incremental processing with `incremental_strategy='merge'`.
- Used `load_date` as a watermark column.
- Applied a two-day lookback window to account for late-arriving records.

Example:

```sql
{% set max_date %}

    select dateadd(
        day,
        -2,
        coalesce(max(load_date), '1900-01-01')
    )
    from {{ this }}

{% endset %}
```

This approach allows the pipeline to reprocess a small historical window instead of relying exclusively on the latest processed date.

### 2. Data Transformation Using dbt

Developed transformation models to prepare raw billing data for analytical consumption.

Key transformations:
- Column standardization and renaming.
- Data type conversions.
- Data cleaning and preparation.
- Business logic implementation.
- Reusable SQL transformations using dbt.

### 3. Surrogate Key Generation

Implemented surrogate keys using `dbt_utils.generate_surrogate_key()` to create unique identifiers for dimensional entities.

Example:

```sql
{{ dbt_utils.generate_surrogate_key([
    'patient_id',
    'patient_age',
    'patient_gender'
]) }}
```

These keys support consistent relationships between fact and dimension tables.

### 4. Dimensional Data Modelling

Designed a Star Schema to organize healthcare billing information for analytical workloads.

**Dimension Tables**

| Dimension | Description |
|---|---|
| DIM_CUSTOMERS | Patient-related attributes |
| DIM_DEPARTMENTS | Hospital department details |
| DIM_DOCTORS | Doctor information |
| DIM_HOSPITAL | Hospital branch and geographical details |
| DIM_PAYMENTS | Payment and payer information |
| DIM_SERVICES | Service categories and service details |

**Fact Table**

`FACT_HOSPITAL_BILLING`

Contains billing measures and foreign keys connecting the fact records to their respective dimensions.

Key measures:
- Quantity
- Unit Price
- Total Amount
- Insurance Amount

## 📊 Business Analytics

The transformed warehouse enables analysis of important healthcare business metrics.

Some analytical areas include:

1. **Revenue Analysis**
   - Total hospital billing revenue.
   - Revenue by hospital branch.
   - Revenue by department.
   - Revenue by service category.

2. **Patient Visit Analysis**
   - Patient visit distribution.
   - Inpatient versus outpatient visits.
   - Patient distribution across departments.

3. **Payment Analysis**
   - Payment status distribution.
   - Insurance amount analysis.
   - Revenue distribution by payer type.

4. **Service Utilization**
   - Most frequently used hospital services.
   - Service-wise billing amounts.
   - Department-wise service utilization.

## 📁 Project Structure

```text
Healthcare-Data-Warehouse/
│
├── models/
│   ├── staging/
│   │   └── stg_hospital_billing.sql
│   │
│   ├── intermediate/
│   │   └── int_hospital_billing.sql
│   │
│   └── marts/
│       ├── dimensions/
│       │   ├── dim_customers.sql
│       │   ├── dim_departments.sql
│       │   ├── dim_doctors.sql
│       │   ├── dim_hospital.sql
│       │   ├── dim_payments.sql
│       │   └── dim_services.sql
│       │
│       └── facts/
│           └── fact_hospital_billing.sql
│
├── macros/
│
├── tests/
│
├── seeds/
│
├── dbt_project.yml
├── packages.yml
└── README.md
```

*Adjust the filenames and folders to match your actual GitHub repository.*

## 💡 Key Engineering Concepts Demonstrated

- Cloud Data Warehousing
- ELT Pipeline Development
- Incremental Data Loading
- MERGE-Based Incremental Processing
- Watermark-Based Data Processing
- Late-Arriving Data Handling
- SQL Transformations
- dbt Model Development
- Jinja Templating
- Surrogate Key Generation
- Star Schema Modelling
- Fact and Dimension Tables
- Healthcare Data Analytics

## 🚀 Project Outcomes

The project demonstrates how raw hospital billing data can be transformed into an organized analytical data warehouse.

The implementation provides:
- A structured ELT workflow using Snowflake and dbt.
- Incremental processing with a late-arriving data lookback window.
- Reusable and modular transformation models.
- Surrogate key-based dimensional relationships.
- Analytics-ready fact and dimension tables.
- A foundation for hospital revenue and operational analysis.

## 🔮 Future Enhancements

- Implement automated dbt data quality testing.
- Integrate Apache Airflow for pipeline orchestration.
- Implement dbt snapshots for historical tracking.
- Develop interactive Power BI dashboards.
- Add automated pipeline monitoring and failure notifications.

## 👨‍💻 Author

**Subhash Vikkurthi**

Aspiring Data Engineer | Snowflake | dbt | SQL | Python | AWS

- GitHub: [https://github.com/subhash-vikkurthi]
- LinkedIn: [https://www.linkedin.com/in/subhash-vikkurthi-827ba4392/]

---

⭐ If you find this project interesting, feel free to explore the repository!
