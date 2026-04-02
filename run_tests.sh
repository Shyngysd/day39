#!/bin/bash

# Test runner script for Linux/macOS

echo "🧪 Running Flutter Tests with Coverage..."
echo ""

# Clean previous coverage
rm -rf coverage/

# Run tests with coverage
echo "📊 Generating coverage report..."
flutter test --coverage

# Check if lcov is installed
if command -v lcov &> /dev/null; then
    echo ""
    echo "📈 Coverage Summary:"
    lcov --list coverage/lcov.info
    
    echo ""
    echo "🌐 Generating HTML report..."
    genhtml coverage/lcov.info -o coverage/html
    
    echo ""
    echo "✅ HTML coverage report generated in: coverage/html/index.html"
    echo "   Open it in your browser to view detailed coverage."
else
    echo ""
    echo "⚠️  lcov not installed"
    echo "Install with: brew install lcov (macOS) or apt-get install lcov (Linux)"
    echo ""
    echo "📄 Coverage data saved to: coverage/lcov.info"
fi

echo ""
echo "✨ Done!"
