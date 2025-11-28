#!/bin/bash

echo "🔧 Setting up iOS Simulator MCP Server..."

# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "❌ Homebrew is not installed. Please install it from https://brew.sh/"
    exit 1
fi

echo "✅ Homebrew found"

# Check if idb is already installed
if command -v idb &> /dev/null; then
    echo "✅ fb-idb is already installed"
else
    echo "📦 Installing fb-idb (Facebook iOS Development Bridge)..."
    brew tap facebook/fb
    brew install idb-companion
    
    if [ $? -eq 0 ]; then
        echo "✅ fb-idb installed successfully"
    else
        echo "❌ Failed to install fb-idb"
        exit 1
    fi
fi

# Install npm dependencies
echo "📦 Installing npm dependencies..."
npm install

# Build the project
echo "🔨 Building the project..."
npm run build

if [ $? -eq 0 ]; then
    echo "✅ Build successful"
else
    echo "❌ Build failed"
    exit 1
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Make sure an iOS simulator is booted"
echo "2. Add this server to your Claude Code MCP config:"
echo ""
echo "   {"
echo "     \"mcpServers\": {"
echo "       \"ios-simulator\": {"
echo "         \"command\": \"node\","
echo "         \"args\": [\"$(pwd)/dist/index.js\"]"
echo "       }"
echo "     }"
echo "   }"
echo ""
echo "3. Restart Claude Code"
echo ""
