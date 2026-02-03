# Trading Bot - Copilot Instructions

## Project Overview
Binance Futures Testnet trading bot with CLI interface for placing MARKET and LIMIT orders. Minimal but production-aware: validation layer, structured logging, and error handling.

## Architecture & Key Components

### Entry Point & CLI Pattern
- **`cli.py`**: CLI argument parser using `argparse` (symbol, side, type, quantity, optional price)
- **Data Flow**: Args → Validators → Client initialization → `place_order()` → Response formatting
- **Error Handling**: Try-catch wraps entire main() with specific handler types (ValueError for validation, generic Exception for API/network)

### Module Organization
```
bot/
├── client.py       # Binance client setup + testnet URL override
├── orders.py       # Order placement logic with logging + exception handling
├── validators.py   # Input validation (symbol, side, type, quantity)
└── logging_config.py # Logger setup with file handler → trading.log
```

## Key Patterns & Conventions

### Validation Pattern
All CLI inputs validated before API calls. Validators:
- Uppercase input (e.g., `BTC` → `BTCUSDT`)
- Check constraints (USDT pairs only, BUY/SELL only, qty > 0)
- LIMIT orders require price parameter
- Raise `ValueError` with user-friendly messages

See `bot/validators.py` for examples.

### Logging Convention
- File-based logging to `trading.log` with timestamp + level + message
- Log format: `"%(asctime)s | %(levelname)s | %(message)s"`
- Log API requests (params) and responses (full response object)
- Log specific error types: `BinanceAPIException` → "API ERROR", generic → "NETWORK ERROR"

Imported as: `from bot.logging_config import logger`

### Order Placement Flow
1. Build params dict with symbol, side, type, quantity
2. If LIMIT: add price + `timeInForce="GTC"` (Good-Till-Cancel)
3. Call `client.futures_create_order(**params)`
4. Extract orderId, status, executedQty, avgPrice from response
5. Log request + response before returning

## Critical Implementation Details

### Testnet Configuration
- Client instantiation in `client.py` overrides URL: `client.FUTURES_URL = "https://testnet.binancefuture.com/fapi"`
- Environment variables: `BINANCE_API_KEY`, `BINANCE_API_SECRET` from `.env`
- Missing keys raise `RuntimeError` with clear message

### Dependencies
- `python-binance`: Client library (exceptions in `binance.exceptions`)
- `python-dotenv`: Environment variable loading

## Common Tasks

### Adding New Order Type
1. Update `validate_order_type()` in `validators.py`
2. Add conditional params in `place_order()` (e.g., STOP_LOSS needs stopPrice)
3. Update CLI help text in `cli.py`
4. Test with Binance testnet

### Adding New Validation
1. Create validator function in `validators.py` following pattern: validate → transform → return
2. Call in `main()` after parsing args
3. Raise `ValueError` with descriptive message on failure

### Testing Orders
Command examples in README:
```bash
python cli.py --symbol BTCUSDT --side BUY --type MARKET --quantity 0.01
python cli.py --symbol BTCUSDT --side SELL --type LIMIT --quantity 0.01 --price 30000
```

## Notes for Contributors
- **Testnet Only**: Design assumes testnet; production deployment requires API endpoint review + risk management
- **USDT-M Only**: Code restricts to USDT perpetual futures (enforce in validators)
- **Logging Scope**: Request/response logging helps audit trail for debugging API issues
- **Error Messages**: User-facing validation messages should remain simple (see cli.py exception handlers)
