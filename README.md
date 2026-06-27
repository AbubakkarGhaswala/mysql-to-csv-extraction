# MySQL to CSV Extraction Pipeline

## Overview

This project demonstrates a simple Data Engineering extraction pipeline that connects to a MySQL database, extracts customer and order data, and exports the data into CSV files using Python and Pandas.

The objective of this project is to understand the fundamentals of database extraction and file generation, which are common tasks performed by Data Engineers.

---

## Tech Stack

* Python
* MySQL
* Pandas
* mysql-connector-python
* SQL

---

## Project Structure

```text
mysql-to-csv/
│
├── sql/
│   ├── create_database.sql
│   ├── create_tables.sql
│   └── insert_data.sql
│
├── scripts/
│   ├── db_connection.py
│   ├── extract_customers.py
│   └── extract_orders.py
│
├── output/
│   ├── customers.csv
│   └── orders.csv
│
├── requirements.txt
├── .gitignore
└── README.md
```

---

## Database Tables

### customers

Stores customer information.

Columns:

* customer_id
* full_name
* email
* city
* state
* signup_date

### orders

Stores order information.

Columns:

* order_id
* customer_id
* product_name
* quantity
* price
* order_date

---

## Data Flow

```text
MySQL Database
        ↓
Python Scripts
        ↓
SQL Queries
        ↓
Pandas DataFrames
        ↓
CSV Files
```

---

## Features

* Connects to a MySQL database
* Extracts data from multiple tables
* Dynamically retrieves column names
* Creates Pandas DataFrames from query results
* Exports extracted data to CSV files
* Organizes project files using a modular folder structure

---

## Outputs

### customers.csv

Contains exported customer records.

### orders.csv

Contains exported order records.

---

## Setup Instructions

### Clone Repository

```bash
git clone https://github.com/AbubakkarGhaswala/mysql-to-csv-extraction.git
cd mysql-to-csv-extraction
```

### Install Dependencies

```bash
pip install -r requirements.txt
```

### Execute Scripts

```bash
python scripts/extract_customers.py
python scripts/extract_orders.py
```

---

## Future Improvements

* Incremental data extraction
* Environment variable configuration
* Logging and monitoring
* Error handling and retries
* Scheduled execution using Apache Airflow

---

## Author

Abubakkar Ghaswala

Aspiring Data Engineer passionate about building scalable data pipelines and solving real-world data problems.
