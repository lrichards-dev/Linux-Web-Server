#!/bin/bash

echo "=================================="
echo "   SERVER STATUS REPORT"
echo "=================================="

echo ""
echo "--- IP Address ---"
ip -4 addr show eth0 | grep inet

echo ""
echo "--- Listening Ports ---"
ss -tlnp

echo ""
echo "--- Nginx Status ---"
service nginx status

echo ""
echo "--- Firewall Rules ---"
sudo iptables -L --line-numbers

echo ""
echo "--- HTTP Test ---"
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)
echo "HTTP Response Code: $HTTP_CODE"

if [ "$HTTP_CODE" = "200" ]; then
    echo "Server is working correctly!"
else
    echo "WARNING: Server returned unexpected code."
fi

echo ""
echo "=================================="
echo "   END OF REPORT"
echo "=================================="
