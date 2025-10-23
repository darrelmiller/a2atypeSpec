#!/usr/bin/env pwsh
# TypeSpec Multi-Protocol Build Script
# Builds REST API (OpenAPI), gRPC (Protobuf), and JSON-RPC (JSON Schema) from shared models

param(
    [switch]$Clean,
    [switch]$Help
)

if ($Help) {
    Write-Host "TypeSpec Multi-Protocol Build Script" -ForegroundColor Green
    Write-Host ""
    Write-Host "Usage: .\build.ps1 [-Clean] [-Help]" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Options:" -ForegroundColor Yellow
    Write-Host "  -Clean    Clean output directories before building"
    Write-Host "  -Help     Show this help message"
    Write-Host ""
    Write-Host "Output:" -ForegroundColor Yellow
    Write-Host "  ./dist/rest/         REST API OpenAPI specification"
    Write-Host "  ./dist/grpc/         gRPC Protobuf files"
    Write-Host "  ./dist/jsonrpc/      JSON-RPC JSON Schema bundle"
    Write-Host ""
    exit 0
}

Write-Host "🚀 TypeSpec Multi-Protocol Build Script" -ForegroundColor Green
Write-Host "==========================================" -ForegroundColor Green

# Function to check if a command exists
function Test-Command($command) {
    $null = Get-Command $command -ErrorAction SilentlyContinue
    return $?
}

# Check if TypeSpec compiler is installed
if (-not (Test-Command "tsp")) {
    Write-Host "❌ TypeSpec compiler not found. Please install it first:" -ForegroundColor Red
    Write-Host "   npm install -g @typespec/compiler" -ForegroundColor Yellow
    exit 1
}

# Clean output directories if requested
if ($Clean) {
    Write-Host "🧹 Cleaning output directories..." -ForegroundColor Yellow
    if (Test-Path "./dist") {
        Remove-Item -Recurse -Force "./dist"
    }
    Write-Host "✅ Output directories cleaned" -ForegroundColor Green
}

# Create output directories
Write-Host "📁 Creating output directories..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path "./dist/rest" | Out-Null
New-Item -ItemType Directory -Force -Path "./dist/grpc" | Out-Null
New-Item -ItemType Directory -Force -Path "./dist/jsonrpc" | Out-Null

$buildSuccess = $true
$startTime = Get-Date

# Build 1: REST API (OpenAPI)
Write-Host ""
Write-Host "🔨 Building REST API (OpenAPI)..." -ForegroundColor Cyan
Write-Host "   Source: main.tsp" -ForegroundColor Gray
Write-Host "   Output: ./dist/rest/" -ForegroundColor Gray

try {
    tsp compile main.tsp --config tspconfig.yaml --output-dir ./dist/rest
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ REST API build successful" -ForegroundColor Green
    } else {
        Write-Host "❌ REST API build failed" -ForegroundColor Red
        $buildSuccess = $false
    }
} catch {
    Write-Host "❌ REST API build failed: $_" -ForegroundColor Red
    $buildSuccess = $false
}

# Build 2: gRPC (Protobuf)
Write-Host ""
Write-Host "🔨 Building gRPC Service (Protobuf)..." -ForegroundColor Cyan
Write-Host "   Source: grpc.tsp" -ForegroundColor Gray
Write-Host "   Output: ./dist/grpc/" -ForegroundColor Gray

try {
    tsp compile grpc.tsp --emit @typespec/protobuf --output-dir ./dist/grpc
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ gRPC build successful" -ForegroundColor Green
    } else {
        Write-Host "❌ gRPC build failed" -ForegroundColor Red
        $buildSuccess = $false
    }
} catch {
    Write-Host "❌ gRPC build failed: $_" -ForegroundColor Red
    $buildSuccess = $false
}

# Build 3: JSON-RPC (JSON Schema)
Write-Host ""
Write-Host "🔨 Building JSON-RPC Service (JSON Schema)..." -ForegroundColor Cyan
Write-Host "   Source: jsonRpc.tsp" -ForegroundColor Gray
Write-Host "   Output: ./dist/jsonrpc/" -ForegroundColor Gray

try {
    tsp compile jsonRpc.tsp --config tspconfig.jsonrpc.yaml --output-dir ./dist/jsonrpc
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ JSON-RPC build successful" -ForegroundColor Green
    } else {
        Write-Host "❌ JSON-RPC build failed" -ForegroundColor Red
        $buildSuccess = $false
    }
} catch {
    Write-Host "❌ JSON-RPC build failed: $_" -ForegroundColor Red
    $buildSuccess = $false
}

# Summary
$endTime = Get-Date
$duration = $endTime - $startTime

Write-Host ""
Write-Host "📊 Build Summary" -ForegroundColor Green
Write-Host "================" -ForegroundColor Green
Write-Host "Duration: $($duration.TotalSeconds.ToString('F2')) seconds" -ForegroundColor Gray

if ($buildSuccess) {
    Write-Host "🎉 All builds completed successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Generated outputs:" -ForegroundColor Yellow
    
    # Check and list generated files
    if (Test-Path "./dist/rest/@typespec/openapi3/rest-api.yaml") {
        Write-Host "  📄 REST API: ./dist/rest/@typespec/openapi3/rest-api.yaml" -ForegroundColor Gray
    }
    
    if (Test-Path "./dist/grpc/@typespec/protobuf/person/v1.proto") {
        Write-Host "  📄 gRPC Proto: ./dist/grpc/@typespec/protobuf/person/v1.proto" -ForegroundColor Gray
    }
    
    if (Test-Path "./dist/jsonrpc/@typespec/json-schema/jsonrpc-schemas.json") {
        Write-Host "  📄 JSON-RPC Schema: ./dist/jsonrpc/@typespec/json-schema/jsonrpc-schemas.json" -ForegroundColor Gray
    }
    
    Write-Host ""
    Write-Host "🚀 Ready to use your multi-protocol API!" -ForegroundColor Green
} else {
    Write-Host "💥 Some builds failed. Check the errors above." -ForegroundColor Red
    exit 1
}