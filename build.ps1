#!/usr/bin/env pwsh
# A2A Protocol Multi-Transport Build Script
# Builds REST API (OpenAPI), gRPC (Protobuf), and JSON-RPC (JSON Schema) from A2A protocol models

param(
    [switch]$Clean,
    [switch]$Help
)

if ($Help) {
    Write-Host "A2A Protocol Multi-Transport Build Script" -ForegroundColor Green
    Write-Host ""
    Write-Host "Usage: .\build.ps1 [-Clean] [-Help]" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Options:" -ForegroundColor Yellow
    Write-Host "  -Clean    Clean output directories before building"
    Write-Host "  -Help     Show this help message"
    Write-Host ""
    Write-Host "Output:" -ForegroundColor Yellow
    Write-Host "  ./outputs/rest/      A2A REST API OpenAPI specification"
    Write-Host "  ./outputs/grpc/      A2A gRPC Protobuf files"
    Write-Host "  ./outputs/jsonrpc/   A2A JSON-RPC JSON Schema bundle"
    Write-Host ""
    exit 0
}

Write-Host "🚀 A2A Protocol Multi-Transport Build Script" -ForegroundColor Green
Write-Host "==============================================" -ForegroundColor Green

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
    if (Test-Path "./outputs") {
        Remove-Item -Recurse -Force "./outputs"
    }
    Write-Host "✅ Output directories cleaned" -ForegroundColor Green
}

# Create output directories
Write-Host "📁 Creating output directories..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path "./outputs/rest" | Out-Null
New-Item -ItemType Directory -Force -Path "./outputs/grpc" | Out-Null
New-Item -ItemType Directory -Force -Path "./outputs/jsonrpc" | Out-Null

$buildSuccess = $true
$startTime = Get-Date

# Build 1: A2A REST API (OpenAPI)
Write-Host ""
Write-Host "🔨 Building A2A REST API (OpenAPI)..." -ForegroundColor Cyan
Write-Host "   Source: main.tsp (with jsonEnums.tsp)" -ForegroundColor Gray
Write-Host "   Output: ./outputs/rest/" -ForegroundColor Gray

try {
    tsp compile main.tsp --import ./jsonEnums.tsp --config tspconfig.yaml
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ A2A REST API build successful" -ForegroundColor Green
    } else {
        Write-Host "❌ A2A REST API build failed" -ForegroundColor Red
        $buildSuccess = $false
    }
} catch {
    Write-Host "❌ A2A REST API build failed: $_" -ForegroundColor Red
    $buildSuccess = $false
}

# Build 2: A2A gRPC (Protobuf)
Write-Host ""
Write-Host "🔨 Building A2A gRPC Service (Protobuf)..." -ForegroundColor Cyan
Write-Host "   Source: grpc.tsp (with protoEnums.tsp)" -ForegroundColor Gray
Write-Host "   Output: ./outputs/grpc/" -ForegroundColor Gray

try {
    tsp compile grpc.tsp --import ./protoEnums.tsp --config tspconfig.grpc.yaml
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ A2A gRPC build successful" -ForegroundColor Green
    } else {
        Write-Host "❌ A2A gRPC build failed" -ForegroundColor Red
        $buildSuccess = $false
    }
} catch {
    Write-Host "❌ A2A gRPC build failed: $_" -ForegroundColor Red
    $buildSuccess = $false
}

# Build 3: A2A JSON-RPC (JSON Schema)
Write-Host ""
Write-Host "🔨 Building A2A JSON-RPC Service (JSON Schema)..." -ForegroundColor Cyan
Write-Host "   Source: jsonRpc.tsp (with jsonEnums.tsp)" -ForegroundColor Gray
Write-Host "   Output: ./outputs/jsonrpc/" -ForegroundColor Gray

try {
    tsp compile jsonRpc.tsp --import ./jsonEnums.tsp --config tspconfig.jsonrpc.yaml
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✅ A2A JSON-RPC build successful" -ForegroundColor Green
    } else {
        Write-Host "❌ A2A JSON-RPC build failed" -ForegroundColor Red
        $buildSuccess = $false
    }
} catch {
    Write-Host "❌ A2A JSON-RPC build failed: $_" -ForegroundColor Red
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
    Write-Host "🎉 All A2A protocol builds completed successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Generated A2A protocol outputs:" -ForegroundColor Yellow
    
    # Check and list generated files
    if (Test-Path "./outputs/rest/a2a-rest-api.yaml") {
        Write-Host "  📄 A2A REST API: ./outputs/rest/a2a-rest-api.yaml" -ForegroundColor Gray
    }
    
    if (Test-Path "./outputs/grpc/a2a/v1.proto") {
        Write-Host "  📄 A2A gRPC Proto: ./outputs/grpc/a2a/v1.proto" -ForegroundColor Gray
    }
    
    if (Test-Path "./outputs/jsonrpc/a2a-jsonrpc-schemas.json") {
        Write-Host "  📄 A2A JSON-RPC Schema: ./outputs/jsonrpc/a2a-jsonrpc-schemas.json" -ForegroundColor Gray
    }
    
    Write-Host ""
    Write-Host "🤖 A2A Protocol Implementation Ready!" -ForegroundColor Green
    Write-Host "   REST API:   HTTP/REST transport with OpenAPI spec" -ForegroundColor Gray
    Write-Host "   gRPC:       High-performance binary transport" -ForegroundColor Gray
    Write-Host "   JSON-RPC:   Lightweight RPC over HTTP" -ForegroundColor Gray
} else {
    Write-Host "💥 Some builds failed. Check the errors above." -ForegroundColor Red
    exit 1
}