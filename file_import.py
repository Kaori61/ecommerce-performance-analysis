# Import dataset into SQL

import pandas as pd
from sqlalchemy import create_engine

# Connect Python to SQL server
engine = create_engine(
    r"mssql+pyodbc://DESKTOP-BHRL86R\SQLEXPRESS/olist_db?driver=ODBC+Driver+17+for+SQL+Server"
)

# Define name and file path
files = {
    "olist_orders": r"C:\Users\Kaori\SQL\e-commerce_performance_analysis\dataset\olist_orders_dataset.csv",
    "olist_order_items": r"C:\Users\Kaori\SQL\e-commerce_performance_analysis\dataset\olist_order_items_dataset.csv",
    "olist_order_payments": r"C:\Users\Kaori\SQL\e-commerce_performance_analysis\dataset\olist_order_payments_dataset.csv",
    "olist_order_reviews": r"C:\Users\Kaori\SQL\e-commerce_performance_analysis\dataset\olist_order_reviews_dataset.csv",
    "olist_customers": r"C:\Users\Kaori\SQL\e-commerce_performance_analysis\dataset\olist_customers_dataset.csv",
    "olist_products": r"C:\Users\Kaori\SQL\e-commerce_performance_analysis\dataset\olist_products_dataset.csv",
    "olist_sellers": r"C:\Users\Kaori\SQL\e-commerce_performance_analysis\dataset\olist_sellers_dataset.csv",
    "olist_geolocation": r"C:\Users\Kaori\SQL\e-commerce_performance_analysis\dataset\olist_geolocation_dataset.csv",
}

# Loop through all files and upload to SQL
for table, file in files.items():
    # utf-8 is appropriate as the data contains special symbols and emojis
    df = pd.read_csv(file, encoding="utf-8")
    # Upload dataframe into SQL
    df.to_sql(table, engine, if_exists="replace", index=False)
    print(f"Imported {table} successfully!")


# r"./dataset/olist_orders_dataset.csv"
# Update the SQL connection string
# Replace DESKTOP-BHRL86R\SQLEXPRESS with your own SQL Server instance name.
# Replace olist_db with your database name.
