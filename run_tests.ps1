# Test runner script for Windows PowerShell

function Run-Tests {
    Write-Host "🧪 Running Flutter Tests..." -ForegroundColor Cyan
    Write-Host ""
    
    flutter test
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "✅ All tests passed!" -ForegroundColor Green
    } else {
        Write-Host ""
        Write-Host "❌ Some tests failed!" -ForegroundColor Red
        exit 1
    }
}

function Run-Tests-Verbose {
    Write-Host "🧪 Running Flutter Tests (Verbose)..." -ForegroundColor Cyan
    Write-Host ""
    
    flutter test -v
}

function Run-Tests-Coverage {
    Write-Host "🧪 Running Flutter Tests with Coverage..." -ForegroundColor Cyan
    Write-Host ""
    
    # Clean previous coverage
    if (Test-Path "coverage") {
        Remove-Item -Recurse -Force "coverage"
    }
    
    Write-Host "📊 Generating coverage report..." -ForegroundColor Yellow
    flutter test --coverage
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "✅ Coverage report generated!" -ForegroundColor Green
        Write-Host ""
        Write-Host "📄 Coverage data saved to: coverage/lcov.info" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "To view coverage online:" -ForegroundColor Yellow
        Write-Host "  1. Go to: https://codecov.io/upload/coverage" -ForegroundColor White
        Write-Host "  2. Upload: coverage/lcov.info" -ForegroundColor White
        Write-Host ""
        Write-Host "Or use coverage tools:" -ForegroundColor Yellow
        Write-Host "  dart run coverage:format_coverage --lcov --in=coverage --out=coverage/lcov.info" -ForegroundColor White
    } else {
        Write-Host ""
        Write-Host "❌ Test execution failed!" -ForegroundColor Red
        exit 1
    }
}

function Run-Single-Test {
    param([string]$TestFile)
    
    Write-Host "🧪 Running single test: $TestFile" -ForegroundColor Cyan
    Write-Host ""
    
    flutter test $TestFile -v
}

function Run-Mapper-Tests {
    Write-Host "🧪 Running Mapper Tests..." -ForegroundColor Cyan
    Write-Host ""
    
    flutter test test/features/notes/data/mappers_test.dart -v
}

function Run-UseCase-Tests {
    Write-Host "🧪 Running Use Case Tests..." -ForegroundColor Cyan
    Write-Host ""
    
    flutter test test/features/notes/domain/add_note_usecase_test.dart -v
}

function Show-Help {
    Write-Host ""
    Write-Host "Flutter Test Runner - Available Commands:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "  .\run_tests.ps1                           # Run all tests" -ForegroundColor White
    Write-Host "  .\run_tests.ps1 -Verbose                  # Run tests with verbose output" -ForegroundColor White
    Write-Host "  .\run_tests.ps1 -Coverage                 # Run tests and generate coverage report" -ForegroundColor White
    Write-Host "  .\run_tests.ps1 -Single <path>            # Run single test file" -ForegroundColor White
    Write-Host "  .\run_tests.ps1 -Mapper                   # Run only mapper tests" -ForegroundColor White
    Write-Host "  .\run_tests.ps1 -UseCase                  # Run only use case tests" -ForegroundColor White
    Write-Host "  .\run_tests.ps1 -Help                     # Show this help" -ForegroundColor White
    Write-Host ""
}

# Main script execution
param(
    [switch]$Verbose,
    [switch]$Coverage,
    [switch]$Mapper,
    [switch]$UseCase,
    [switch]$Help,
    [string]$Single
)

if ($Help) {
    Show-Help
    exit 0
}

if ($Verbose) {
    Run-Tests-Verbose
} elseif ($Coverage) {
    Run-Tests-Coverage
} elseif ($Single) {
    Run-Single-Test -TestFile $Single
} elseif ($Mapper) {
    Run-Mapper-Tests
} elseif ($UseCase) {
    Run-UseCase-Tests
} else {
    if ($args.Count -eq 0 -and -not $MyInvocation.BoundParameters.Keys -contains 'Coverage') {
        Show-Help
    } else {
        Run-Tests
    }
}
