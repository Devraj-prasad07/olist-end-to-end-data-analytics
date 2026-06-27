import pandas as pd
from utils.config import RAW_DATA
from utils.logger import logger

FILES = {
    "customers": "olist_customers_dataset.csv",
    "orders": "olist_orders_dataset.csv",
    "order_items": "olist_order_items_dataset.csv",
    "payments": "olist_order_payments_dataset.csv",
    "products": "olist_products_dataset.csv",
    "sellers": "olist_sellers_dataset.csv"
}


def extract_data():
    """
    Read all CSV files and return them as a dictionary of DataFrames.
    """

    dataframes = {}

    logger.info("Starting data extraction")

    for table_name, file_name in FILES.items():

        file_path = RAW_DATA / file_name

        df = pd.read_csv(file_path)

        dataframes[table_name] = df

        message = f"Loaded {table_name:<12} Rows: {len(df):>7}"

        print(f"✅ {message}")

        logger.info(message)

    logger.info("Data extraction completed")

    return dataframes