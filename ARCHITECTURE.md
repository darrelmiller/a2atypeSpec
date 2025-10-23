# Project Architecture Guidelines

## 🎯 Core Principles

1. **Single Source of Truth**: Core business models are defined once in `models.tsp`
2. **Protocol Separation**: Each transport protocol has its own service definition and specific models
3. **Clean Builds**: Each protocol generates exactly what it needs, nothing more
4. **Developer Experience**: Single command builds all protocols with clear feedback

## 📁 File Responsibilities

| File | Purpose | Dependencies | Contains |
|------|---------|--------------|----------|
| `models.tsp` | Core business models | None | Person, Address (ONLY shared entities) |
| `httpModels.tsp` | REST API models | `models.tsp` | Request/response models for REST |
| `jsonRpcModels.tsp` | JSON-RPC models | `models.tsp` | JSON-RPC wrappers and parameters |
| `main.tsp` | REST service | `models.tsp`, `httpModels.tsp` | HTTP endpoints with OpenAPI |
| `grpc.tsp` | gRPC service | `models.tsp` | Protobuf service with decorators |
| `jsonRpc.tsp` | JSON-RPC service | `models.tsp`, `jsonRpcModels.tsp` | Single JSON-RPC endpoint |

## 🔄 Development Workflow

### Adding New Core Model
```
1. Define in models.tsp (no decorators, pure business model)
2. Add transport-specific wrappers if needed:
   - httpModels.tsp for REST request/response
   - jsonRpcModels.tsp for JSON-RPC parameters  
   - grpc.tsp gets protobuf-decorated copy in namespace
3. Update service operations in main.tsp, grpc.tsp, or jsonRpc.tsp
4. Run: .\build.ps1
```

### Adding New Operation
```
1. Define operation in appropriate service file
2. Create request/response models in transport-specific model file
3. Run: .\build.ps1
```

### Modifying Existing Model
```
1. Edit source .tsp file (never edit generated files)
2. Run: .\build.ps1 -Clean
```

## 🚦 Import Patterns

### Correct Import Structure
```typescript
// In service files (main.tsp, grpc.tsp, jsonRpc.tsp)
import "@typespec/[protocol]";  // Protocol library
import "./models.tsp";          // Core models
import "./[protocol]Models.tsp"; // Protocol-specific models (if exists)

// In model files (httpModels.tsp, jsonRpcModels.tsp)  
import "./models.tsp";          // Core models only
```

### ❌ Anti-patterns
```typescript
// DON'T: Import protocol libraries in model files
import "@typespec/http";  // In httpModels.tsp

// DON'T: Define core models in protocol-specific files
model Person { ... }  // In httpModels.tsp

// DON'T: Mix protocol decorators in shared models
@route("/")
model Person { ... }  // In models.tsp
```

## 🎨 Code Style Guidelines

### Model Naming
- **Core models**: `PascalCase` (Person, Address)
- **Request models**: `PascalCase` + "Request" (GetPersonRequest)
- **Response models**: `PascalCase` + "Response" (ListPersonsResponse)
- **Parameters**: `PascalCase` + "Params" (GetPersonParams)

### Operation Naming
- **REST**: `camelCase` verbs (getPerson, listPersons, createPerson)
- **gRPC**: `PascalCase` verbs (GetPerson, ListPersons, CreatePerson)
- **JSON-RPC**: Method names as strings ("getPerson", "listPersons")

### Field Conventions
- Use `?` for optional fields
- Use `int32` for page sizes, counts
- Use `string` for IDs, tokens
- Use ISO 8601 strings for dates in REST/JSON-RPC
- Use appropriate protobuf types in gRPC

## 🛠 Build Configuration

### Output Targets
- **REST**: OpenAPI YAML only → `./dist/rest/`
- **gRPC**: Protobuf files only → `./dist/grpc/`  
- **JSON-RPC**: JSON Schema bundle only → `./dist/jsonrpc/`

### Configuration Files
- `tspconfig.yaml`: REST API (OpenAPI emitter only)
- `tspconfig.jsonrpc.yaml`: JSON-RPC (JSON Schema emitter only)
- No gRPC config file (uses CLI `--emit` flag)

## 🐛 Troubleshooting

### Common Issues

**Duplicate model errors**
- Check imports - don't redefine models
- Ensure gRPC models are in PersonAPI namespace

**Build failures**
- Run `.\build.ps1 -Clean` first
- Check TypeSpec compiler: `tsp --version`
- Verify all imports resolve correctly

**Missing generated files**
- Check build script output for errors
- Verify configuration files are correct
- Ensure output directories exist

### Debugging Commands
```powershell
# Check TypeSpec installation
tsp --version

# Validate individual files
tsp compile main.tsp --no-emit
tsp compile grpc.tsp --no-emit
tsp compile jsonRpc.tsp --no-emit

# Build with debug output
tsp compile main.tsp --debug
```

## 📊 Expected Outputs

After successful build (`.\build.ps1`):

```
dist/
├── rest/
│   └── @typespec/openapi3/
│       └── rest-api.yaml          ← OpenAPI 3.0 spec
├── grpc/
│   └── @typespec/protobuf/
│       └── person/
│           └── v1.proto            ← gRPC service definition
└── jsonrpc/
    └── @typespec/json-schema/
        └── jsonrpc-schemas.json    ← JSON Schema bundle
```

Each file should contain:
- **rest-api.yaml**: HTTP endpoints, request/response schemas
- **v1.proto**: gRPC service, message definitions with field numbers
- **jsonrpc-schemas.json**: All JSON-RPC models including wrappers