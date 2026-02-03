# Binance Futures Testnet Trading Bot

## Features
- Place MARKET and LIMIT orders
- BUY and SELL supported
- CLI based input
- Validation layer
- Structured logging
- Error handling
- Uses Binance Futures Testnet

## Setup

pip install -r requirements.txt

Create .env file:

BINANCE_API_KEY=xxx
BINANCE_API_SECRET=xxx

## Run Examples

MARKET:

python cli.py --symbol BTCUSDT --side BUY --type MARKET --quantity 0.01

LIMIT:

python cli.py --symbol BTCUSDT --side SELL --type LIMIT --quantity 0.01 --price 30000

## Logs
All API requests and responses are stored in trading.log

## Assumptions
- Only USDT-M futures supported
- Testnet environment only
