import pandas as pd

PRIMARY_KEYS = {
    "customers": "customer_id",
    "orders": "order_id",
    "products": "product_id",
    "payments": [
        "order_id",
        "payment_sequential"
    ],
    "order_items": [
        "order_id",
        "order_item_id"
    ],
    "sellers": "seller_id"
}

REQUIRED_COLUMNS = {

    "customers": [
        "customer_id",
        "customer_unique_id",
        "customer_zip_code_prefix",
        "customer_city",
        "customer_state"
    ],

    "orders": [
        "order_id",
        "customer_id",
        "order_status",
        "order_purchase_timestamp",
        "order_approved_at",
        "order_delivered_carrier_date",
        "order_delivered_customer_date",
        "order_estimated_delivery_date"
    ],

    "products": [
        "product_id",
        "product_category_name",
        "product_name_lenght",
        "product_description_lenght",
        "product_photos_qty",
        "product_weight_g",
        "product_length_cm",
        "product_height_cm",
        "product_width_cm"
    ],

    "payments": [
        "order_id",
        "payment_sequential",
        "payment_type",
        "payment_installments",
        "payment_value"
    ],

    "order_items": [
        "order_id",
        "order_item_id",
        "product_id",
        "seller_id",
        "shipping_limit_date",
        "price",
        "freight_value"
    ],

    "sellers": [
        "seller_id",
        "seller_zip_code_prefix",
        "seller_city",
        "seller_state"
    ]
}

def validate_not_empty(df: pd.DataFrame) -> bool:
    """
    Check whether the DataFrame is empty.
    Returns True if valid, otherwise False.
    """

    if df.empty:
        print("❌ Validation Failed: Dataset is empty.")
        return False

    print(f"✅ Validation Passed: {len(df)} rows found.")
    return True


def validate_required_columns(df:pd.DataFrame,required_columns:list) -> bool:
    """
    Check whether the DataFrame contains all required columns.
    Returns True if valid, otherwise False.
    """

    missing_columns = [col for col in required_columns if col not in df.columns]
    
    if missing_columns: 
        print(f"❌ Validation Failed: Missing required columns: {missing_columns}")
        return False
    
    print("✅ Validation Passed: All required columns are present.")
    return True



def validate_primary_key(df: pd.DataFrame, primary_key) -> bool:
    """
    Validate primary key (supports single and composite primary keys).
    Returns True if valid, otherwise False.
    """

    # ---------- Single Primary Key ----------
    if isinstance(primary_key, str):

        if df[primary_key].isnull().any():
            print(f"❌ Validation Failed: Primary key '{primary_key}' contains NULL values.")
            return False

        if df[primary_key].duplicated().any():
            print(f"❌ Validation Failed: Primary key '{primary_key}' contains duplicate values.")
            return False

    # ---------- Composite Primary Key ----------
    elif isinstance(primary_key, list):

        if df[primary_key].isnull().any().any():
            print(f"❌ Validation Failed: Composite primary key {primary_key} contains NULL values.")
            return False

        if df.duplicated(subset=primary_key).any():
            print(f"❌ Validation Failed: Composite primary key {primary_key} contains duplicate values.")
            return False

    print("✅ Validation Passed: Primary key is valid.")
    return True



def validate_all_datasets(datasets):

    print("\nStarting Validation...\n")

    for table_name, df in datasets.items():

        print(f"🔍 Validating {table_name}...")

        if not validate_not_empty(df):
            return False

        if not validate_required_columns(
            df,
            REQUIRED_COLUMNS[table_name]
        ):
            return False

        if not validate_primary_key(
            df,
            PRIMARY_KEYS[table_name]
        ):
            return False

        print(f"✅ {table_name} validation passed.\n")

    print("🎉 All datasets passed validation.\n")

    return True