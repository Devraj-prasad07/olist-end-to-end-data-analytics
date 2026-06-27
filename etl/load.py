import pandas as pd
from utils.logger import logger

import pandas as pd
from utils.logger import logger


def load_dataframe(df: pd.DataFrame, table_name: str, engine):

    try:

        df.to_sql(
            name=table_name,
            con=engine,
            if_exists="append",
            index=False,
            method="multi",
            chunksize=1000
        )

        message = f"Loaded {len(df):,} rows into {table_name}"

        print(f"✅ {message}")

        logger.info(message)

    except Exception as e:

        error_message = f"Failed loading {table_name}: {e}"

        print(f"❌ {error_message}")

        logger.error(error_message)


def load_all_tables(datasets, engine):
    """
    Load all datasets into PostgreSQL
    """

    load_order = [
        "customers",
        "sellers",
        "products",
        "orders",
        "payments",
        "order_items"
    ]

    print("\nStarting Database Load...\n")
    logger.info("Starting Database Load")

    for table in load_order:

        load_dataframe(
            datasets[table],
            table,
            engine
        )

    print("\nDatabase Load Completed ✅")
    logger.info("Database Load Completed Successfully")