import argparse

from bot.client import get_client
from bot.orders import place_order
from bot.validators import (
    validate_symbol,
    validate_side,
    validate_order_type,
    validate_quantity
)


def parse_args():
    parser = argparse.ArgumentParser(description="Binance Futures Testnet Trading Bot")

    parser.add_argument("--symbol", required=True)
    parser.add_argument("--side", required=True)
    parser.add_argument("--type", required=True)
    parser.add_argument("--quantity", required=True, type=float)
    parser.add_argument("--price", type=float)

    return parser.parse_args()


def main():
    args = parse_args()

    try:
        symbol = validate_symbol(args.symbol)
        side = validate_side(args.side)
        order_type = validate_order_type(args.type, args.price)
        qty = validate_quantity(args.quantity)

        print("\n=== ORDER REQUEST ===")
        print("Symbol:", symbol)
        print("Side:", side)
        print("Type:", order_type)
        print("Quantity:", qty)
        if args.price:
            print("Price:", args.price)

        client = get_client()

        result = place_order(
            client,
            symbol,
            side,
            order_type,
            qty,
            args.price
        )

        print("\n✅ ORDER SUCCESS")
        print(result)

    except ValueError as e:
        print("❌ Validation Error:", e)

    except Exception as e:
        print("❌ Order Failed:", e)


if __name__ == "__main__":
    main()
