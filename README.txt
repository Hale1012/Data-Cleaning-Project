Data Cleaning Project

This repository contains the files I used to generate data and clean it using MySQL.

- DataGen.py: Generates sample data using Python and the Faker library. The script outputs the generated data to a CSV file.

- DataCleaningQueries.sql: Contains SQL queries used to import, clean, transform, and validate the data inside MySQL. These queries handle tasks such as formatting dates, handling NULL or empty values, and standardizing data formats.

- WorkerInfo.csv: Raw dataset

- FinalData.csv: Data after queries in MySQL

---

Usage

1. Run `DataGen.py` to create the sample dataset CSV.  
2. Import the CSV into your MySQL database (using `LOAD DATA INFILE` or your preferred method).  
3. Execute the SQL queries in `DataCleaningQueries.sql` to clean and prepare the data for analysis.