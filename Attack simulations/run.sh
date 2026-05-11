#!/bin/bash
# SOC Attack Simulation Tool - Startup Script
# BN301 - Security Operations Center

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║         SOC ATTACK SIMULATION TOOL - BN301               ║"
echo "║         Security Operations Center                        ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""
echo "[*] Checking nmap..."
if ! command -v nmap &> /dev/null; then
    echo "[!] nmap not found. Install with: brew install nmap"
    exit 1
fi
echo "[+] nmap found: $(nmap --version | head -1)"
echo ""
echo "[*] Starting Flask server on http://localhost:5050"
echo "[*] Press Ctrl+C to stop"
echo ""
python3 app.py
