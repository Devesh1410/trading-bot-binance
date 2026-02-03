def validate_symbol(symbol: str):
    symbol = symbol.upper()
    if not symbol.endswith("USDT"):
        raise ValueError("Only USDT-M pairs allowed (example: BTCUSDT)")
    return symbol


def validate_side(side: str):
    side = side.upper()
    if side not in ["BUY", "SELL"]:
        raise ValueError("Side must be BUY or SELL")
    return side


def validate_order_type(order_type: str, price):
    order_type = order_type.upper()

    if order_type not in ["MARKET", "LIMIT"]:
        raise ValueError("Order type must be MARKET or LIMIT")

    if order_type == "LIMIT" and price is None:
        raise ValueError("LIMIT order requires --price")

    return order_type


def validate_quantity(qty: float):
    if qty <= 0:
        raise ValueError("Quantity must be greater than zero")
    return qty
