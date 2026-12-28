from pathlib import Path

project_root = Path(__file__).parent.parent
print(project_root)

csv_path = project_root / "records.csv"

# import csv module
import csv


# loading transformed file into csv
def load_data(records):
    with open(csv_path, "w", newline="") as file:
        fieldnames = ["Cart_ID","User_id","Product_id","Product","Price","Quantity","Total","Discount_%","Discounted_Total"]


        write = csv.DictWriter(file, fieldnames=fieldnames)


        write.writeheader()
        write.writerows(records)








