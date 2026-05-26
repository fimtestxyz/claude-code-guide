#!/bin/bash

# Configuration
PORT=5500
DIR="/Volumes/wwk_nvme/Users/wwkoon/.openclaw/workspace/claude_test"

# Function to display error and exit
error_exit() {
    echo "❌ Error: $1" >&2
    exit 1
}

# 1. Verify cloudflared installation
if ! command -v cloudflared &> /dev/null; then
    echo "⚠️  cloudflared is not installed or not in PATH."
    echo "   To install it, run:"
    echo "     On macOS (Homebrew): brew install cloudflared"
    echo "     On Ubuntu/Debian:    sudo apt-get install cloudflared"
    echo "     On Linux (Binary):   curl -L --output /usr/local/bin/cloudflared https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64 && chmod +x /usr/local/bin/cloudflared"
    echo ""
    error_exit "Please install cloudflared and try again."
fi

# 2. Check if the port is already in use
if lsof -Pi :$PORT -sTCP:LISTEN -t &>/dev/null; then
    error_exit "Port $PORT is already in use. Please free up the port or change PORT in the script."
fi

echo "🚀 Initializing local Python HTTP server on port $PORT..."
# Spin up Python server in the background and discard logs
python3 -m http.server -d "$DIR" "$PORT" > /dev/null 2>&1 &
SERVER_PID=$!

# Ensure server started
sleep 1
if ! kill -0 $SERVER_PID &>/dev/null; then
    error_exit "Failed to launch Python HTTP server."
fi

echo "✅ Python HTTP server is running in the background (PID: $SERVER_PID)."

# 3. Graceful termination handler (trap SIGINT / SIGTERM)
cleanup() {
    echo ""
    echo "🛑 Shutting down tunnel and local servers..."
    if kill -0 $SERVER_PID &>/dev/null; then
        kill $SERVER_PID
        echo "✅ Background Python server (PID: $SERVER_PID) terminated successfully."
    fi
    exit 0
}
trap cleanup SIGINT SIGTERM EXIT

echo "🌐 Spawning Cloudflare secure public tunnel..."
echo "👉 Look for logs starting with 'https://*.trycloudflare.com' below to access your app!"
echo "💡 Press Ctrl+C at any time to shut down both the tunnel and server."
echo "-------------------------------------------------------------"

# Start cloudflared Quick Tunnel (free anonymous tunnel)
cloudflared tunnel --url "http://localhost:$PORT"
