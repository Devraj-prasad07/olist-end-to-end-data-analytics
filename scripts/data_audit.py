import pandas as pd
from pathlib import Path

# -------------------------------------------------------
# Project Paths
# -------------------------------------------------------

BASE_DIR = Path(__file__).resolve().parent.parent

RAW_DATA = BASE_DIR / "data" / "raw"

FILES = {
    "Customers": "olist_customers_dataset.csv",
    "Orders": "olist_orders_dataset.csv",
    "Order Items": "olist_order_items_dataset.csv",
    "Payments": "olist_order_payments_dataset.csv",
    "Products": "olist_products_dataset.csv",
    "Sellers": "olist_sellers_dataset.csv"
}


def audit_dataset(table_name, file_name):
    """Perform basic data audit on a CSV file."""

    file_path = RAW_DATA / file_name

    print("\n" + "=" * 70)
    print(f"{table_name}")
    print("=" * 70)

    try:
        df = pd.read_csv(file_path)

        print(f"Rows             : {df.shape[0]}")
        print(f"Columns          : {df.shape[1]}")
        print(f"Duplicate Rows   : {df.duplicated().sum()}")

        print("\nMissing Values")
        print(df.isnull().sum())

        print("\nData Types")
        print(df.dtypes)

    except Exception as e:
        print(f"Error : {e}")


def main():

    print("=" * 70)
    print("OLIST DATA AUDIT")
    print("=" * 70)

    for table_name, file_name in FILES.items():
        audit_dataset(table_name, file_name)


if __name__ == "__main__":
    main()