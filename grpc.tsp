import "@typespec/protobuf";
import "./models.tsp";
import "./protoEnums.tsp";
import "./gRPCMessages.tsp";

using TypeSpec.Protobuf;
using A2AModel;
using A2AEnums;

@package({
  name: "a2a.v1",
})
namespace A2AProtobuf {
  // Protobuf versions of A2A models with field decorators
  // 
  // ARCHITECTURAL NOTE: Model duplication is required here due to TypeSpec protobuf emitter constraints.
  // The protobuf emitter requires all models referenced within a @package namespace to have protobuf 
  // decorators (@message, @field). Since our shared models in models.tsp serve multiple transports 
  // (REST/gRPC/JSON-RPC), they cannot have protobuf-specific decorators without breaking other emitters.
  // 
  // Additional protobuf-specific requirements:
  // - oneof instead of discriminated unions for complex types
  // - string timestamps instead of utcDateTime for protobuf compatibility
  // - explicit field numbering for wire format stability

  // Use the protobuf-compatible enums from protoEnums.tsp
  alias TaskState = A2AEnums.TaskState;
  alias Role = A2AEnums.Role;

  // All core models are defined in models.tsp with protobuf decorators
  // The models.tsp namespace is already configured as a protobuf package

  // Request/Response messages are defined in gRPCMessages.tsp

  // A2A gRPC service definition
  @Protobuf.service
  interface A2AService {
    SendMessage(...SendMessageRequest): SendMessageResponse;
    // Note: Streaming will be handled in the actual proto generation
    SendStreamingMessage(...SendMessageRequest): StreamResponse;
    GetTask(...GetTaskRequest): Task;
    ListTasks(...ListTasksRequest): ListTasksResponse;
    CancelTask(...CancelTaskRequest): Task;
    // Note: Streaming will be handled in the actual proto generation  
    TaskResubscription(...TaskResubscriptionRequest): StreamResponse;
    GetAgentCard(...GetAgentCardRequest): AgentCard;
  }
}