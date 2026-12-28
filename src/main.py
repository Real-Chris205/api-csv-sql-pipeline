from extract import extract_data

from transform import transform_data

from load import load_data

from validate import validate_data

def main():
    data = extract_data()

    if data  is None :
        print("Extraction failed. Pipeline stopped.")

        return 

    print("Extraction successful.")

    records = transform_data(data)
    print(f"Transformation completed: {len(records)} records.")

    load_data(records)
    print("CSV loading completed successfully.")

    validate_data()
    print("validation completed successfully")
    print("Pipeline finished successfully.")




if __name__ == "__main__":
    main()