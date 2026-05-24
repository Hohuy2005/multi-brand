def get_orders(store_id):
    return f"""
        SELECT * FROM orders 
        WHERE store_id = {store_id}
    """

def get_order_items():
    return "SELECT * FROM order_items"

def get_products():
    return "SELECT * FROM products"

def get_customers():
    return "SELECT * FROM customers"