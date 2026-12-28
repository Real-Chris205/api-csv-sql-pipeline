# import the request module
import requests

def extract_data():
    url = "https://dummyjson.com/carts"

    try:
        response = requests.get(url, timeout=10)
        response.raise_for_status()

        data = response.json()
        

        print("Request Successfull")

    except requests.exceptions.RequestException as e:
        print(f"An error occured : {e}")
        return None

    return data


if __name__ == "__main__":
    data = extract_data()
    print(data)








