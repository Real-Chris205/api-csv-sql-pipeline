# transforming extracted file
def transform_data(data):
    records = []

    for cart in data["carts"]:
        for product in cart["products"]:
            record = {
                "Cart_ID": cart['id'],
                "User_id": cart['userId'],
                "Product_id": product['id'],
                "Product": product['title'],
                "Price": product['price'],
                "Quantity": product['quantity'],
                "Total": product['total'],
                "Discount_%": product['discountPercentage'],
                "Discounted_Total": product['discountedTotal']
            
            }

            records.append(record)

    return records        




