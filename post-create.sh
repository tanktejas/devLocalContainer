#!/bin/bash
set -e

echo "🚀 Running post-create setup..."

# Start frontend (Vite app)
echo "📦 Starting frontend dev server..."
cd /workspaces/printpdf
npm install
npm run dev &

# Start Auth backend
echo "🔑 Starting Auth backend..."
cd /workspaces/printpdf/Auth_backend
npm install
nodemon server.js &

# Start MCP backend
echo "🧠 Starting MCP backend..."
cd /workspaces/printpdf/mcpbackend
npm install
nodemon server.js &

# Start Main backend
echo "🖥️ Starting main backend..."
cd /workspaces/printpdf/backend
npm install
nodemon server.js &

echo "✅ All services started in background."
