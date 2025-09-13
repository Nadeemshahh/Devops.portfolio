#!/bin/bash
set -e

echo "🔄 Updating Homebrew..."
brew update

echo "📦 Installing Nginx..."
brew install nginx

echo "🚀 Starting Nginx..."
brew services start nginx

echo "📝 Creating website..."
WEBROOT="/usr/local/var/www"
mkdir -p $WEBROOT
echo "<h1>🚀 My First DevOps Project</h1><p>Hello from Nginx on macOS!</p>" > $WEBROOT/index.html

echo "✅ Nginx is installed and serving your website!"
echo "🌐 Visit: http://localhost:8080"
