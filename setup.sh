#!/bin/bash

# MERN Backend Setup Script (current folder)

echo "✅ Starting MERN backend setup in current folder..."

# Step 1: Initialize npm if package.json doesn't exist
if [ ! -f package.json ]; then
    echo "Initializing npm project..."
    npm init -y
fi

# Step 2: Install dependencies
echo "Installing dependencies..."
npm install express mongoose dotenv cors cookie-parser bcryptjs jsonwebtoken multer pdf-parse tesseract.js @google/generative-ai

# Step 3: Install dev dependencies
echo "Installing dev dependencies..."
npm install --save-dev nodemon

# Step 4: Add scripts to package.json
echo "Adding npm scripts..."
node -e "
const fs = require('fs');
const pkg = require('./package.json');
pkg.scripts = pkg.scripts || {};
pkg.scripts.start = 'node server.js';
pkg.scripts.dev = 'nodemon server.js';
fs.writeFileSync('package.json', JSON.stringify(pkg, null, 2));
console.log('✅ Scripts added to package.json');
"

echo "✅ Setup complete! You can now run:"
echo "   npm run dev   # for development"
echo "   npm start     # for production"
