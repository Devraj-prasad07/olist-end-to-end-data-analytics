from etl.extract import extract_data
from etl.transform import apply_transformations
from etl.load import load_all_tables
from etl.validators import validate_all_datasets
from etl.reset_database import reset_database
from utils.database import get_engine
from utils.logger import logger


def main():

    logger.info("ETL Pipeline Started")

    print("=" * 60)
    print("STARTING ETL PIPELINE")
    print("=" * 60)

    # Database Connection
    engine = get_engine()

    # Reset Database
    reset_database(engine)

    # Extract Data
    datasets = extract_data()

    # Validate Data
    if not validate_all_datasets(datasets):
        print("\n❌ ETL Pipeline Stopped Due to Validation Failure")
        logger.error("ETL Pipeline Stopped Due to Validation Failure")
        return

    # Transform Data
    datasets = apply_transformations(datasets)

    # Load Data into PostgreSQL
    load_all_tables(
        datasets,
        engine
    )

    print("\n🎉 ETL Pipeline Completed Successfully")
    logger.info("ETL Pipeline Completed Successfully")


if __name__ == "__main__":
    main()