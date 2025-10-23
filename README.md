# a2atypeSpec TypeSpec Project

Multi-protocol API specification project generating REST (OpenAPI), gRPC (Protobuf), and JSON-RPC (JSON Schema) from shared business models.

## 🚀 Quick Start

Run the PowerShell build script to compile all three transport protocols:

```pwsh
# Build all protocols
.\build.ps1

# Clean and rebuild
.\build.ps1 -Clean

# Show help
.\build.ps1 -Help
```

## 📚 Documentation

- **[Architecture Guidelines](ARCHITECTURE.md)** - Detailed project structure and development workflows
- **[Copilot Instructions](.copilot-instructions.md)** - Comprehensive guide for AI assistants
- **[VS Code Setup](.vscode-setup.md)** - IDE configuration and recommended extensions
- **[JSON-RPC Examples](jsonrpc-examples.md)** - Sample requests and responses

## Quick Start

Run the PowerShell build script to compile all three transport protocols:

```pwsh
# Build all protocols
.\build.ps1

# Clean and rebuild
.\build.ps1 -Clean

# Show help
.\build.ps1 -Help
```

## Manual Setup

1. Install TypeSpec compiler:
   ```pwsh
   npm install -g @typespec/compiler
   ```
2. Install dependencies:
   ```pwsh
   npm install
   ```

## Manual Build Commands

3. Build the REST API spec (OpenAPI):
   ```pwsh
   tsp compile main.tsp --config tspconfig.yaml --output-dir ./dist/rest
   ```
4. Build the gRPC spec (Protobuf):
   ```pwsh
   tsp compile grpc.tsp --emit @typespec/protobuf --output-dir ./dist/grpc
   ```
5. Build the JSON-RPC spec (JSON Schema):
   ```pwsh
   tsp compile jsonRpc.tsp --config tspconfig.jsonrpc.yaml --output-dir ./dist/jsonrpc
   ```

## Files

### Core Models
- `models.tsp`: **Shared core models** (Person, Address only)

### Transport-Specific Files
- `main.tsp`: REST API service definition
- `httpModels.tsp`: REST API request/response models
- `grpc.tsp`: gRPC service definition with protobuf decorators
- `jsonRpc.tsp`: JSON-RPC service definition
- `jsonRpcModels.tsp`: JSON-RPC request/response wrapper models

### Configuration
- `tspconfig.yaml`: REST API configuration (OpenAPI only)
- `tspconfig.jsonrpc.yaml`: JSON-RPC configuration (JSON Schema only)
- `build.ps1`: **PowerShell build script for all protocols**

### Documentation
- `jsonrpc-examples.md`: Example JSON-RPC requests and responses
- `package.json`: Node.js dependencies
- `.gitignore`: Ignore build artifacts

## Generated Output
- `./dist/rest/@typespec/openapi3/rest-api.yaml`: **REST API OpenAPI specification** ✅
- `./dist/grpc/@typespec/protobuf/person/v1.proto`: **gRPC Protobuf file** ✅
- `./dist/jsonrpc/@typespec/json-schema/jsonrpc-schemas.json`: **JSON-RPC JSON Schema bundle** ✅

## Dependencies Installed
- `@typespec/openapi3`: OpenAPI 3.0 emitter ✅
- `@typespec/json-schema`: JSON Schema emitter ✅
- `@typespec/protobuf`: Protobuf/gRPC emitter ✅
- `@typespec/http`: HTTP service definitions ✅
- `@typespec/rest`: REST API patterns ✅

## Shared Models
All three transport protocols (REST, gRPC, JSON-RPC) use the same core business models:
- **Person**: Core entity with id, firstName, lastName, email, age, dateOfBirth, and address
- **Address**: Nested entity with street, city, state, zipCode, and country

Each transport protocol has its own request/response models that wrap these core entities appropriately.

## Architecture
- **Shared Models** (`models.tsp`): Core business models shared between all services
- **REST API** (`main.tsp`): HTTP endpoints with OpenAPI generation
- **gRPC API** (`grpc.tsp`): gRPC service with protobuf generation
- **JSON-RPC API** (`jsonRpc.tsp`): **JSON-RPC 2.0 service** with single endpoint handling multiple methods
- **Separate Compilation**: Each service compiles independently while sharing model definitions

## JSON-RPC Features
- **JSON-RPC 2.0 Compliance**: Full request/response/error model support
- **Single Endpoint**: `/jsonrpc` POST endpoint handles all methods
- **Method Dispatch**: Uses `method` field to determine operation
- **Shared Models**: Reuses the same Person/Address models as REST and gRPC
- **Parameter Wrapping**: Each method has typed parameter models
- **Error Handling**: Standard JSON-RPC error response format
