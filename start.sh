#!/bin/bash

# Set Java 11 environment (macOS)
export JAVA_HOME=/opt/homebrew/opt/openjdk@11

# Run both backend and frontend together
echo "Starting Backend and Frontend..."
echo "Backend will be available at: http://localhost:8080"
echo "Frontend will be available at: http://localhost:3000"
echo ""
npm run dev

