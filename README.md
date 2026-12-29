# Bindeshwari Interiors — Business Analytics Project

An end-to-end analytics project built around an interior and furniture business. The aim was to bring together the available business records, city-market information and furniture competitor listings, analyse them with Python and SQL, and present the results in Power BI in a format that is useful to the business owner.

This project is also part of my Data Analyst portfolio. I worked on the data preparation, analysis, database export and dashboard development.

> **Data note:** The business-order dataset is simulated for analysis and is not a verified record of the company's historical transactions. The furniture dataset contains online product listings, not actual sales. City income values are state-level proxies where noted, not city-specific income figures.

## Project overview

The project looks at three separate datasets:

1. **Business records** — order values, payments received, outstanding amounts, work categories, lead sources, locations and project status.
2. **City-market dataset** — population, population density, state-level income proxies and operational metro length for selected cities.
3. **Furniture listings** — product names, listed prices and source/brand information collected for competitor price comparison.

The three datasets are kept separate because they describe different subjects and do not share a reliable common key for joining.

## Tools used

- **Excel** — reviewing and documenting source data.
- **Python (Jupyter Notebook, Pandas, NumPy, Matplotlib, Seaborn)** — data inspection, validation, exploratory data analysis, feature engineering and preparation of final datasets.
- **MySQL** — storing the prepared datasets in separate tables and querying them for analysis.
- **Power BI** — building interactive report pages and communicating the findings visually.
- **Git and GitHub** — version control and project documentation.

## Project workflow

1. Reviewed the source datasets and their structure.
2. Checked data types, missing values, duplicate records and key fields.
3. Performed EDA to understand distributions and patterns in each dataset.
4. Created additional analytical fields where useful, such as date parts, outstanding amounts, collection percentage, population conversions and standardised furniture product categories.
5. Exported the prepared datasets into separate MySQL tables.
6. Queried and validated the tables in MySQL.
7. Built Power BI dashboards to present the business, city-market and furniture-listing analysis.

## Power BI dashboard

The report uses a consistent layout and colour palette across its pages. The screenshots below are from the dashboard version saved in this repository.

### 1. Business Overview

Summarises recorded orders, agreed order value, amounts received, outstanding amounts, monthly activity, project status, work categories, lead sources and locations.

![Business Overview dashboard](Dashboard%20Screenshot%20V1/Report%20Dashboard_page-0001.jpg)

### 2. City Market Analysis

Compares selected cities using population, population density, state-level income proxies and operational metro length. These indicators are intended for initial market comparison, not as proof of customer demand or guaranteed expansion potential.

![City Market Analysis dashboard](Dashboard%20Screenshot%20V1/Report%20Dashboard_page-0002.jpg)

### 3. Furniture Market Analysis

Compares collected online furniture listings by product/category and source, including average, median, minimum and maximum listed prices.

![Furniture Market Analysis dashboard](Dashboard%20Screenshot%20V1/Report%20Dashboard_page-0003.jpg)

## Repository structure

```text
Bindeshwari Interiors Analysis/
├── Dashboard Screenshot V1/
│   ├── Report Dashboard_page-0001.jpg
│   ├── Report Dashboard_page-0002.jpg
│   └── Report Dashboard_page-0003.jpg
├── Data Cleaning & EDA with Python/
│   └── Data Cleaning & EDA.ipynb
├── MySQL Database/
│   └── Bindeshwari_interiors_clean_database.sql
├── Power BI Dashboard/
│   └── Report Dashboard.pbix
├── Raw Dataset/
│   ├── Bindeshwari Interior Dataset.csv
│   ├── Top 10 Furniture Products.xlsx
│   └── top 10 cities dataset.csv
└── Data Dictionary.xlsx
```

## Main analytical areas

### Business analysis
- Recorded order count and agreed order value.
- Amount received and outstanding amount.
- Work-category and lead-source comparisons.
- Location-level and time-based summaries.
- Project-status distribution.

### City-market analysis
- Population comparison across selected cities.
- Population density comparison.
- State-level income proxy comparison.
- Reported operational metro length.
- Side-by-side city indicators for exploratory market screening.

### Furniture-listing analysis
- Listing count by standardised product/category.
- Median and average listed price.
- Minimum-to-maximum listed price ranges.
- Price comparison across listing sources.

## Important limitations

- The business dataset is simulated. Its results should be treated as an illustrative case study, not as actual historical company performance.
- The business data does not contain a complete register of all enquiries and lost leads. Therefore, an actual lead-conversion rate or verified reasons for lost enquiries cannot be calculated.
- Furniture prices are observed online listing prices. They do not represent completed transactions, the business's own costs, profit margins or market share.
- The number of listings from a source should not be interpreted as the size or market share of that competitor.
- Income figures in the city dataset include state-level proxies and should not be described as city-specific income.
- City population and geographic boundaries may use different definitions. Comparisons should be interpreted with the source notes in mind.
- The city dataset is useful for market screening, but additional research on local demand, competition, operating costs and customer acquisition would be needed before making an expansion decision.

## Running the project

### Python notebook
Open `Data Cleaning & EDA with Python/Data Cleaning & EDA.ipynb` in Jupyter Notebook. Update source-file paths if your local folder differs, install the notebook's required Python packages, and run the cells in order.

### MySQL
The SQL folder contains the queries used for table inspection and example analysis. Create the database and import or prepare the three datasets before running the analytical queries. Connection usernames and passwords are intentionally not documented in this repository; use your own local credentials and do not commit passwords.

### Power BI
Open `Power BI Dashboard/Report Dashboard.pbix` in Power BI Desktop. The report was developed using a local MySQL database, so update the data-source settings to match your own server, database and credentials before refreshing.

## Project purpose

I built this project to practise and demonstrate a complete analytics workflow—from working with source data and analysing it in Python, to storing it in MySQL and presenting the results in Power BI. I also wanted the dashboards to be understandable to a business owner, not only to someone with a data background.

---

**Author:** Satyam Vishwakarma  
**Repository:** [bindeshwari-interiors-analysis](https://github.com/satyamskv/bindeshwari-interiors-analysis)
