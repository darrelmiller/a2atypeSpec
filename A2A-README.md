# A2A Protocol TypeSpec Implementation

This project implements the **Agent-to-Agent (A2A) Protocol v0.3.0** using TypeSpec, generating specifications for three transport mechanisms from a single source of truth.

## 🤖 About A2A Protocol

The A2A Protocol is an open standard for communication between independent AI agent systems. It enables:

- **Agent Discovery** via Agent Cards
- **Task Management** with lifecycle states
- **Multi-turn Conversations** with context preservation
- **Streaming Updates** for real-time interactions
- **Multiple Transport Protocols** (REST, gRPC, JSON-RPC)

**Official Specification**: https://purple-moss-0838db51e.3.azurestaticapps.net/specification/

## 🚀 Generated Outputs

This TypeSpec implementation generates three A2A-compliant transport implementations:

### 1. REST API (HTTP/JSON)
- **OpenAPI 3.0** specification
- **File**: `./outputs/rest/a2a-rest-api.yaml`
- **Endpoints**: 
  - `POST /v1/message:send` - Send message to agent
  - `POST /v1/message:stream` - Send with streaming (SSE)
  - `GET /v1/tasks/{id}` - Get task status
  - `GET /v1/tasks` - List tasks
  - `POST /v1/tasks/{id}:cancel` - Cancel task
  - `GET /v1/card` - Get agent capabilities

### 2. gRPC (Protocol Buffers)
- **Protocol Buffers v3** service definition
- **File**: `./outputs/grpc/a2a/v1.proto`
- **Package**: `a2a.v1`
- **Service**: `A2AService` with streaming support

### 3. JSON-RPC 2.0
- **JSON Schema** bundle for all A2A data types
- **File**: `./outputs/jsonrpc/a2a-jsonrpc-schemas.json`
- **Methods**: `message/send`, `message/stream`, `tasks/get`, etc.
- **Endpoint**: `/a2a/jsonrpc` with streaming at `/a2a/jsonrpc/stream`

## 🛠️ Quick Start

### Prerequisites
```bash
npm install -g @typespec/compiler
npm install -g @typespec/openapi3
npm install -g @typespec/protobuf
npm install -g @typespec/json-schema
npm install -g @typespec/http
```

### Build All Transports
```powershell
# Build all three A2A protocol transports
.\build.ps1

# Clean build (removes outputs first)
.\build.ps1 -Clean

# Show help
.\build.ps1 -Help
```

### Individual Builds
```bash
# REST API only
tsp compile main.tsp --config tspconfig.yaml

# gRPC only  
tsp compile grpc.tsp --config tspconfig.grpc.yaml

# JSON-RPC only
tsp compile jsonRpc.tsp --config tspconfig.jsonrpc.yaml
```

## 📁 Project Structure

```
a2atypeSpec/
├── models.tsp              # Core A2A protocol models (Task, Message, Artifact)
├── main.tsp               # A2A REST API service definition
├── httpModels.tsp         # REST-specific request/response models
├── grpc.tsp              # A2A gRPC service with protobuf decorators
├── jsonRpc.tsp           # A2A JSON-RPC service definition  
├── jsonRpcModels.tsp     # JSON-RPC parameter and result models
├── build.ps1             # Multi-transport build script
├── tspconfig.*.yaml      # Transport-specific configurations
└── outputs/              # Generated A2A protocol files
    ├── rest/             # OpenAPI specification
    ├── grpc/             # Protocol Buffers
    └── jsonrpc/          # JSON Schema bundle
```

## 🔧 A2A Core Models

### Task Lifecycle
```typescript
enum TaskState {
  TASK_STATE_SUBMITTED: "SUBMITTED",
  TASK_STATE_WORKING: "WORKING", 
  TASK_STATE_COMPLETED: "COMPLETED",
  TASK_STATE_FAILED: "FAILED",
  TASK_STATE_CANCELLED: "CANCELLED",
  TASK_STATE_INPUT_REQUIRED: "INPUT_REQUIRED",
  TASK_STATE_REJECTED: "REJECTED",
  TASK_STATE_AUTH_REQUIRED: "AUTH_REQUIRED",
}
```

### Core Entities
- **Task** - Stateful unit of work with artifacts and history
- **Message** - Communication turn between client and agent
- **Artifact** - Output generated during task execution
- **Part** - Content units (text, file, or structured data)
- **AgentCard** - Agent discovery and capability metadata

## 🌐 Transport Compliance

All three transports implement identical A2A functionality:

| Feature | REST | gRPC | JSON-RPC |
|---------|------|------|----------|
| Send Message | ✅ | ✅ | ✅ |
| Streaming | ✅ (SSE) | ✅ (Native) | ✅ (SSE) |
| Task Management | ✅ | ✅ | ✅ |
| Agent Discovery | ✅ | ✅ | ✅ |
| Error Handling | ✅ | ✅ | ✅ |

## 📚 Documentation

- **A2A Protocol Spec**: https://purple-moss-0838db51e.3.azurestaticapps.net/specification/
- **TypeSpec Docs**: https://typespec.io/
- **Implementation Guide**: `.copilot-instructions.md`

## 🚦 Example Usage

### REST API
```bash
curl -X POST http://localhost:8080/v1/message:send \
  -H "Content-Type: application/json" \
  -d '{
    "message": {
      "message_id": "msg-123",
      "role": "user", 
      "parts": [{"type": "text", "text": "Hello agent!"}]
    }
  }'
```

### gRPC
```proto
// Generated proto at outputs/grpc/a2a/v1.proto
service A2AService {
  rpc SendMessage(SendMessageRequest) returns (SendMessageResponse);
  rpc GetTask(GetTaskRequest) returns (Task);
}
```

### JSON-RPC
```json
{
  "jsonrpc": "2.0",
  "method": "message/send",
  "params": {
    "message": {
      "message_id": "msg-123",
      "role": "user",
      "parts": [{"type": "text", "text": "Hello agent!"}]
    }
  },
  "id": "req-123"
}
```

## 🔄 Development Workflow

1. **Modify Core Models** - Update `models.tsp` for shared A2A structures
2. **Update Transport Models** - Adjust transport-specific models as needed
3. **Build & Test** - Run `.\build.ps1` to generate all outputs
4. **Validate** - Check generated files against A2A specification
5. **Deploy** - Use generated specs to implement A2A-compliant agents

---

**🤝 Contributing**: This implementation follows the official A2A Protocol specification. All changes should maintain compliance across all three transports.