from sqlalchemy import text
from utils.logger import logger


def reset_database(engine):
    """
    Reset all tables before loading fresh data.
    Development mode only.
    """

    truncate_query = """
    TRUNCATE TABLE
        order_items,
        payments,
        orders,
        products,
        sellers,
        customers
    RESTART IDENTITY CASCADE;
    """

    try:

        with engine.begin() as conn:
            conn.execute(text(truncate_query))

        print("✅ Database reset completed")
        logger.info("Database reset completed")

    except Exception as e:

        print(f"❌ Database reset failed: {e}")
        logger.error(f"Database reset failed: {e}")

        raise