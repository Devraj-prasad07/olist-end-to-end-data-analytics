import pandas as pd


def transform_products(df: pd.DataFrame) -> pd.DataFrame:
    """
    Clean products dataset
    """

    df = df.copy()

    # Fix incorrect column names from source dataset
    df.rename(
        columns={
            "product_name_lenght": "product_name_length",
            "product_description_lenght": "product_description_length"
        },
        inplace=True
    )

    return df


def transform_orders(df: pd.DataFrame) -> pd.DataFrame:
    """
    Convert order dates into datetime
    """

    df = df.copy()

    date_columns = [
        "order_purchase_timestamp",
        "order_approved_at",
        "order_delivered_carrier_date",
        "order_delivered_customer_date",
        "order_estimated_delivery_date"
    ]

    for col in date_columns:
        df[col] = pd.to_datetime(df[col])

    return df


def transform_order_items(df: pd.DataFrame) -> pd.DataFrame:

    df = df.copy()

    df["shipping_limit_date"] = pd.to_datetime(
        df["shipping_limit_date"]
    )

    return df

def apply_transformations(datasets):
    """
    Apply transformations to all datasets.
    """

    transformers = {
        "products": transform_products,
        "orders": transform_orders,
        "order_items": transform_order_items
    }

    for table_name, transformer in transformers.items():

        datasets[table_name] = transformer(
            datasets[table_name]
        )

    return datasets