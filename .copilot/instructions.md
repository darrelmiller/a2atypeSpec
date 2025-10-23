## TypeSpec Multi-Protocol Project Instructions

This project generates API specifications for three transport protocols from shared business models using Microsoft TypeSpec.

### Project Structure Rules

**Core Business Models** (`models.tsp`):
- Contains ONLY models shared across ALL three protocols (Person, Address)
- NO protocol-specific decorators or transport concerns
- Import this in all other files

**Transport-Specific Organization**:
- `main.tsp` + `httpModels.tsp` = REST API (generates OpenAPI)
- `grpc.tsp` = gRPC service (generates Protobuf, contains decorated model copies)
- `jsonRpc.tsp` + `jsonRpcModels.tsp` = JSON-RPC (generates JSON Schema)

### Build System

**Primary Build Method**: Always use `.\build.ps1` to build all protocols
- `.\build.ps1` - Build all three protocols
- `.\build.ps1 -Clean` - Clean rebuild
- Individual builds are for debugging only

**Expected Outputs**:
- REST: `./dist/rest/@typespec/openapi3/rest-api.yaml`
- gRPC: `./dist/grpc/@typespec/protobuf/person/v1.proto`
- JSON-RPC: `./dist/jsonrpc/@typespec/json-schema/jsonrpc-schemas.json`

### Code Patterns

**Adding Core Model**:
1. Define in `models.tsp` (protocol-agnostic)
2. Add transport wrappers in protocol-specific model files
3. Update service operations
4. Run `.\build.ps1`

**Import Pattern**:
```typescript
// Service files
import "@typespec/[protocol]";
import "./models.tsp";
import "./[protocol]Models.tsp";

// Model files  
import "./models.tsp";  // Only core models
```

**gRPC Special Case**: Must redefine models with protobuf decorators in PersonAPI namespace due to package requirements.

### Naming Conventions
- Core models: PascalCase (Person, Address)
- Operations: camelCase for REST/JSON-RPC, PascalCase for gRPC
- Files: camelCase.tsp (httpModels.tsp)

### Anti-Patterns to Avoid
- Don't put request/response models in `models.tsp`
- Don't add protocol decorators to shared models
- Don't edit generated files in `./dist/`
- Don't define models in multiple places (except gRPC namespace requirement)