# API → CSV → SQL Data Pipeline

## Project Overview

This project implements an end-to-end data pipeline that extracts e-commerce cart data from a REST API, transforms nested JSON responses into structured records, loads the transformed data into a CSV file, validates data quality, and finally loads the data into a PostgreSQL database for querying and analysis.

The pipeline is developed using Python and PostgreSQL, with individual modules responsible for extraction, transformation, loading, validation, and orchestration.




## Technologies Used

- **Python 3.14** – Data extraction, transformation, loading, validation, and pipeline orchestration.
- **Requests** – Making HTTP requests to retrieve data from the REST API.
- **Pandas** – Data inspection and validation.
- **CSV** – Intermediate storage for transformed records.
- **PostgreSQL** – Relational database for storing and querying the processed data.
- **pgAdmin 4** – PostgreSQL database management.
- **Visual Studio Code** – Development environment.
- **Git and GitHub** – Version control and project hosting.
- **API Source:** [DummyJSON Carts API](https://dummyjson.com/carts)






## Pipeline Workflow

The pipeline follows these stages:

1. **Extraction:** Retrieve cart data from the DummyJSON REST API using Python Requests.
2. **Transformation:** Flatten the nested JSON response into structured records, with one row representing a product within a cart.
3. **CSV Loading:** Write the transformed records into `records.csv` using Python's CSV module.
4. **Data Validation:** Use Pandas to inspect the CSV data for missing values, duplicates, invalid values, data types, and business rule violations.
5. **Database Loading:** Import the validated CSV records into a PostgreSQL table named cart_products using pgAdmin 4.
6. **SQL Validation and Analysis:** Run SQL queries to verify the imported records, check data integrity, and perform basic analysis.






## Project Structure

```text
api-csv-sql-pipeline/
│
├── src/
│   ├── extract.py       # Extracts data from the REST API
│   ├── transform.py     # Transforms nested JSON into flat records
│   ├── load.py          # Loads transformed records into CSV
│   ├── validate.py      # Performs data quality checks
│   └── main.py          # Orchestrates the pipeline
│
├── sql/
│   ├── 01_create_table.sql
│   ├── 02_data_validation.sql
│   └── 03_data_analysis.sql
│
├── records.csv          # Transformed dataset
├── README.md
└── .gitignore
```

The `src` directory contains the Python pipeline modules, while the `sql` directory contains the database creation, validation, and analysis scripts.





## Data Quality and Validation

Data validation was performed at both the Python and PostgreSQL stages.

### Python Validation
The CSV dataset was inspected for:

- Missing values.
- Duplicate records.
- Data types.
- Invalid quantities.
- Invalid prices.
- Discount percentages outside the permitted range.
- Business rule violations involving total and discounted total calculations.

### PostgreSQL Validation
After importing the CSV data, additional database checks were performed to verify:

- Total imported records.
- Missing values in important columns.
- Surrogate key uniqueness.
- Column data types and identity configuration.
- Business rule compliance.
- Duplicate cart-product combinations.

### Data Quality Findings

- Total records imported: 114.
- Missing values: None found.
- One exact duplicate record was identified in the source data.
- The duplicate involved Cart ID 7 and Product ID 56 (Electric Stove).
- Both records were preserved for investigation rather than automatically deleted.
- Separate surrogate keys were generated for the two records.




## SQL Analysis

After loading the data into PostgreSQL, SQL queries were written to explore the dataset and demonstrate that the imported data could be queried and analysed.

The analysis covered:

1. Top 10 products by total revenue before discounts.
2. Top 10 carts by total value.
3. Top 10 products by quantities sold.
4. Average cart value.
5. Top 5 users by total spending.
6. Total revenue before and after discounts.
7. Top 5 products by total discount amount.

SQL concepts applied include:

- Aggregate functions (`SUM`, `AVG`)
- Grouping (`GROUP BY`)
- Sorting (`ORDER BY`)
- Filtering results (`LIMIT`)
- Common Table Expressions (CTEs)
- Window functions (`RANK`)






## Setup and Execution

### 1. Clone the Repository

```bash
git clone https://github.com/Real-Chris205/api-csv-sql-pipeline.git
cd api-csv-sql-pipeline
```

### 2. Create a Virtual Environment

```bash
python -m venv .venv
```

### 3. Activate the Virtual Environment

For Windows PowerShell:

```powershell
.\.venv\Scripts\Activate.ps1
```

### 4. Install Dependencies

```bash
python -m pip install requests pandas
```

### 5. Run the Pipeline

```bash
python src/main.py
```

The pipeline extracts data from the API, transforms the response, generates the CSV file, and performs data validation.

### 6. PostgreSQL Setup

- Create a PostgreSQL database named `api_csv_sql_pipeline`.
- Execute the SQL script in `sql/01_create_table.sql`.
- Import `records.csv` into the `cart_products` table, excluding `cart_product_key` so PostgreSQL generates it automatically.
- Execute the validation and analysis scripts in the `sql` directory.




## Key Learnings

Through this project, I gained practical experience in:

- Extracting data from REST APIs using Python.
- Working with nested JSON structures.
- Transforming JSON data into structured, tabular records.
- Loading data into CSV files.
- Implementing data quality checks using Pandas.
- Designing PostgreSQL tables with appropriate data types and constraints.
- Using surrogate keys and identity columns.
- Loading CSV data into PostgreSQL.
- Performing database-level validation.
- Writing analytical SQL queries using aggregate functions, CTEs, and window functions.
- Organising Python modules and separating responsibilities through pipeline orchestration.

