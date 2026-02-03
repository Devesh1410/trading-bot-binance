from binance.exceptions import BinanceAPIException
from bot.logging_config import logger



def place_order(client, symbol, side, order_type, quantity, price=None):

    params = {
        "symbol": symbol,
        "side": side,
        "type": order_type,
        "quantity": quantity
    }

    if order_type == "LIMIT":
        params["price"] = price
        params["timeInForce"] = "GTC"

    logger.info(f"REQUEST: {params}")

    try:
        response = client.futures_create_order(**params)

        logger.info(f"RESPONSE: {response}")

        return {
            "orderId": response.get("orderId"),
            "status": response.get("status"),
            "executedQty": response.get("executedQty"),
            "avgPrice": response.get("avgPrice")
        }

    except BinanceAPIException as e:
        logger.error(f"API ERROR: {e.message}")
        raise

    except Exception as e:
        logger.error(f"NETWORK ERROR: {str(e)}")
        raise
