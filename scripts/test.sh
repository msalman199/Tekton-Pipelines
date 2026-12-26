#!/bin/bash
# Test script for the application

echo "=== Test Script Started ==="

# Simulate running tests
echo "Running unit tests..."
sleep 1

echo "Running integration tests..."
sleep 2

echo "Running security tests..."
sleep 1

# Check if build artifacts exist
if [ -f "build/dist/app.txt" ]; then
    echo "✓ Build artifacts found"
    echo "✓ All tests passed"
    exit 0
else
    echo "✗ Build artifacts not found"
    echo "✗ Tests failed"
    exit 1
fi

echo "=== Test Script Completed ==="
