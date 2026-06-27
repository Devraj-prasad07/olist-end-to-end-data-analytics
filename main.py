from etl.extract import extract_data
from etl.transform import apply_transformations
from etl.load import load_all_tables
from utils.database import get_engine
from utils.logger import logger
from etl.reset_database import reset_database


def main():

    logger.info("ETL Pipeline Started")

    print("=" * 60)
    print("STARTING ETL PIPELINE")
    print("=" * 60)

    engine = get_engine()

    reset_database(engine)

    datasets = extract_data()

    datasets = apply_transformations(datasets)

    load_all_tables(
        datasets,
        engine
    )

    print("\nETL Pipeline Completed Successfully")

    logger.info("ETL Pipeline Completed Successfully")


if __name__ == "__main__":
    main()