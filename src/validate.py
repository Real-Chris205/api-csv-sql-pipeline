from pathlib import Path

project_root = Path(__file__).parent.parent


csv_path = project_root / "records.csv"



# import pandas module
import pandas as pd


# reading a csv file
def validate_data():
    records = pd.read_csv(csv_path)

    print(records.head(5))


# DATA VALIDATION

# check for missing values
    print(records.isnull().sum())

#check for duplicate records
    print(records.duplicated().sum())


#inspect the duplicate
    print(records[records.duplicated()])

# inspect the duplicate cart id
    print(records[records["Cart_ID"] == 7])


# display only duplicate records
    print(records[records.duplicated(keep=False)])

# check for data type
    print(records.dtypes)


#check for invalid values

    print(records[ (records["Quantity"] <= 0) ])

    print(records[ (records["Discount_%"] < 0) | (records["Discount_%"] > 100) ])

    print(records[ (records["Price"] <= 0) ])

# bUsiness rule check
    print(records[records["Total"] != (records["Price"] * records["Quantity"]).round(2)])

    print(records[records["Discounted_Total"] != (records["Total"] * (1 - records["Discount_%"] / 100)).round(2)])

#Data dimension shape
    print(records.shape)






