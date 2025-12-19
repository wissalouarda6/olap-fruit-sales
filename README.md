# OLAP Analysis - Fruit Sales in Supermarkets

**University**: Oran1 Ahmed Ben Bella  
**Faculty**: Exact and Applied Sciences  
**Department**: Computer Science  
**Module**: Data Warehousing and Data Mining  
**Author**: Ouhassine Wissal Ouarda / ADSI

## Project Overview

This project demonstrates OLAP (Online Analytical Processing) operations on a simulated dataset of fruit sales across multiple supermarkets, years, and geographic zones.

## Dataset Structure

- **Supermarkets**: s1, s2, s3, s4, s5
- **Fruits**: Orange, Kiwi, Banana, Lemon
- **Years**: 2023, 2024, 2025
- **Zones**: North, South, East, West
- **Quantity**: 0-100 units

## Business Constraints

1. Supermarket s2 **cannot sell** bananas or lemons
2. **No kiwi sales** in 2024
3. All quantities must be between 0 and 100

## OLAP Operations Implemented

### 1. **Complete OLAP Cube**

- Full multidimensional view (Year × Zone × Fruit)

### 2. **SLICE**

- Filter data for year 2025 only

### 3. **DICE**

- Select high-performing sales (quantity > 50)

### 4. **SLICE + DICE**

- Combined filtering: years 2023-2024 with quantity > 40

### 5. **ROLL-UP**

- Aggregate acidic fruits (orange + lemon) into fruit families

### 6. **DRILL-DOWN**

- Detailed analysis of supermarkets s4 and s5 in North zone

## Requirements

```r
install.packages("plotly")
install.packages("dplyr")
```

## Installation

```bash
git clone https://github.com/yourusername/olap-fruit-sales.git
cd olap-fruit-sales
```

## Usage

```r
source("main.R")
```

## Output

The script generates:

- ✅ 6 interactive 3D visualizations
- ✅ 5 CSV export files in `exports/` folder
- ✅ Summary statistics by fruit, zone, year, and supermarket

## Project Structure

```
olap-fruit-sales/
│
├── README.md
├── main.R
├── report.pdf
├── exports/
│   ├── clean_fruit_sales_data.csv
│   ├── sales_by_fruit.csv
│   ├── sales_by_zone.csv
│   ├── sales_by_year.csv
│   └── sales_by_supermarket.csv
└── .gitignore
```

## Key Features

- ✅ Automated data generation with business rules
- ✅ Comprehensive data cleaning pipeline
- ✅ Interactive 3D OLAP visualizations
- ✅ Statistical summaries
- ✅ CSV exports for further analysis

## Academic Context

This project was completed as part of the **Data Warehousing and Data Mining** course at the University of Oran1 Ahmed Ben Bella, demonstrating practical applications of OLAP concepts in business intelligence.
# olap-fruit-sales
