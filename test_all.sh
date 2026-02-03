#!/bin/bash

echo "╔════════════════════════════════════════════════════════════════╗"
echo "║          TRADING BOT - COMPREHENSIVE TEST SUITE               ║"
echo "╚════════════════════════════════════════════════════════════════╝"

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "TEST GROUP 1: VALID ORDER SCENARIOS"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo ""
echo "[1.1] MARKET BUY Order"
python3 cli.py --symbol BTCUSDT --side BUY --type MARKET --quantity 0.01

echo ""
echo "[1.2] MARKET SELL Order"
python3 cli.py --symbol ETHUSDT --side SELL --type MARKET --quantity 0.5

echo ""
echo "[1.3] LIMIT BUY Order with Price"
python3 cli.py --symbol BNBUSDT --side BUY --type LIMIT --quantity 1.5 --price 500

echo ""
echo "[1.4] LIMIT SELL Order with Price"
python3 cli.py --symbol ADAUSDT --side SELL --type LIMIT --quantity 100 --price 1.2

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "TEST GROUP 2: SYMBOL VALIDATION"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo ""
echo "[2.1] Symbol without USDT suffix"
python3 cli.py --symbol BTC --side BUY --type MARKET --quantity 0.01

echo ""
echo "[2.2] Symbol with wrong pair"
python3 cli.py --symbol BTCBUSD --side BUY --type MARKET --quantity 0.01

echo ""
echo "[2.3] Case insensitivity (lowercase)"
python3 cli.py --symbol btcusdt --side buy --type market --quantity 0.01

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "TEST GROUP 3: SIDE VALIDATION"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo ""
echo "[3.1] Invalid side: HOLD"
python3 cli.py --symbol BTCUSDT --side HOLD --type MARKET --quantity 0.01

echo ""
echo "[3.2] Invalid side: SHORT"
python3 cli.py --symbol BTCUSDT --side SHORT --type MARKET --quantity 0.01

echo ""
echo "[3.3] Valid side: sell (lowercase)"
python3 cli.py --symbol BTCUSDT --side sell --type MARKET --quantity 0.01

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "TEST GROUP 4: ORDER TYPE VALIDATION"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo ""
echo "[4.1] Invalid type: STOP"
python3 cli.py --symbol BTCUSDT --side BUY --type STOP --quantity 0.01

echo ""
echo "[4.2] Invalid type: OCO"
python3 cli.py --symbol BTCUSDT --side BUY --type OCO --quantity 0.01

echo ""
echo "[4.3] Valid type: limit (lowercase)"
python3 cli.py --symbol BTCUSDT --side BUY --type limit --quantity 0.01 --price 30000

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "TEST GROUP 5: PRICE REQUIREMENT FOR LIMIT ORDERS"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo ""
echo "[5.1] LIMIT order WITHOUT price (should fail)"
python3 cli.py --symbol BTCUSDT --side BUY --type LIMIT --quantity 0.01

echo ""
echo "[5.2] LIMIT order WITH price (should pass validation)"
python3 cli.py --symbol BTCUSDT --side BUY --type LIMIT --quantity 0.01 --price 35000

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "TEST GROUP 6: QUANTITY VALIDATION"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo ""
echo "[6.1] Quantity = 0 (should fail)"
python3 cli.py --symbol BTCUSDT --side BUY --type MARKET --quantity 0

echo ""
echo "[6.2] Quantity = -5 (should fail)"
python3 cli.py --symbol BTCUSDT --side BUY --type MARKET --quantity -5

echo ""
echo "[6.3] Quantity = 0.00001 (valid small amount)"
python3 cli.py --symbol BTCUSDT --side BUY --type MARKET --quantity 0.00001

echo ""
echo "[6.4] Quantity = 1000.5 (valid large amount)"
python3 cli.py --symbol BTCUSDT --side BUY --type MARKET --quantity 1000.5

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "TEST GROUP 7: COMBINED EDGE CASES"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo ""
echo "[7.1] Mixed case inputs (bTcUsdt, SeLL, LiMiT)"
python3 cli.py --symbol bTcUsdt --side SeLL --type LiMiT --quantity 0.01 --price 29000

echo ""
echo "[7.2] All lowercase inputs"
python3 cli.py --symbol ethusdt --side buy --type market --quantity 0.1

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "LOGGING VERIFICATION"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

echo ""
echo "Latest log entries:"
tail -10 trading.log

echo ""
echo "╔════════════════════════════════════════════════════════════════╗"
echo "║                    TEST SUITE COMPLETED                        ║"
echo "╚════════════════════════════════════════════════════════════════╝"
