import "@typespec/protobuf";
import "./gRPCMessages.tsp";

using TypeSpec.Protobuf;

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
  
  // TaskState enum - reusing values from A2AModel.TaskState
  enum TaskState {
    TASK_STATE_UNSPECIFIED: 0,
    TASK_STATE_SUBMITTED: 1,
    TASK_STATE_WORKING: 2,
    TASK_STATE_COMPLETED: 3,
    TASK_STATE_FAILED: 4,
    TASK_STATE_CANCELLED: 5,
    TASK_STATE_INPUT_REQUIRED: 6,
    TASK_STATE_REJECTED: 7,
    TASK_STATE_AUTH_REQUIRED: 8,
  }

  // Role enum - reusing values from A2AModel.Role
  enum Role {
    USER: 0,
    AGENT: 1,
  }

  // Add protobuf decorators to existing models from A2AModel namespace
  // Note: Due to protobuf package constraints, we need to create local aliases
  
  // Create local aliases with protobuf decorators
  @message
  model Message {
    @field(1) message_id: string;
    @field(2) context_id?: string;
    @field(3) task_id?: string;
    @field(4) role: Role;
    @field(5) parts: Part[];
    @field(6) metadata?: unknown;
    @field(7) extensions?: string[];
    @field(8) reference_task_ids?: string[];
  }

  @message
  model Part {
    @field(1) text?: TextPart;
    @field(2) file?: FilePart;
    @field(3) data?: DataPart;
  }

  @message
  model TextPart {
    @field(1) text: string;
    @field(2) metadata?: unknown;
  }

  @message
  model FilePart {
    @field(1) file_with_uri?: string;
    @field(2) file_with_bytes?: bytes;
    @field(3) mime_type?: string;
    @field(4) name?: string;
    @field(5) metadata?: unknown;
  }

  @message
  model DataPart {
    @field(1) data?: unknown;
    @field(2) metadata?: unknown;
  }

  @message
  model Artifact {
    @field(1) artifact_id: string;
    @field(2) name: string;
    @field(3) description?: string;
    @field(4) parts: Part[];
    @field(5) metadata?: unknown;
    @field(6) extensions?: string[];
  }

  @message
  model TaskStatus {
    @field(1) state: TaskState;
    @field(2) update?: Message;
    @field(3) timestamp?: string; // ISO 8601 timestamp string for protobuf
  }

  @message
  model Task {
    @field(1) id: string;
    @field(2) context_id: string;
    @field(3) status: TaskStatus;
    @field(4) artifacts?: Artifact[];
    @field(5) history?: Message[];
    @field(6) metadata?: unknown;
  }

  @message
  model MessageSendConfiguration {
    @field(1) accepted_output_modes?: string[];
    @field(2) history_length?: int32;
    @field(3) blocking?: boolean;
  }

  @message
  model AgentProvider {
    @field(1) url: string;
    @field(2) organization: string;
  }

  @message
  model AgentCapabilities {
    @field(1) streaming: boolean;
    @field(2) push_notifications: boolean;
    @field(3) state_transition_history: boolean;
  }

  @message
  model AgentSkill {
    @field(1) id: string;
    @field(2) name: string;
    @field(3) description: string;
    @field(4) tags?: string[];
    @field(5) examples?: string[];
    @field(6) input_modes?: string[];
    @field(7) output_modes?: string[];
  }

  @message
  model AgentInterface {
    @field(1) url: string;
    @field(2) transport: string;
  }

  @message
  model AgentCard {
    @field(1) protocol_version: string;
    @field(2) name: string;
    @field(3) description: string;
    @field(4) url: string;
    @field(5) preferred_transport?: string;
    @field(6) additional_interfaces?: AgentInterface[];
    @field(7) provider: AgentProvider;
    @field(8) version: string;
    @field(9) documentation_url?: string;
    @field(10) capabilities: AgentCapabilities;
    @field(11) default_input_modes?: string[];
    @field(12) default_output_modes?: string[];
    @field(13) skills?: AgentSkill[];
    @field(14) supports_authenticated_extended_card?: boolean;
    @field(15) icon_url?: string;
  }

  @message
  model TaskStatusUpdateEvent {
    @field(1) task_id: string;
    @field(2) context_id: string;
    @field(3) status: TaskState;
    @field(4) final: boolean;
    @field(5) metadata?: unknown;
  }

  @message
  model TaskArtifactUpdateEvent {
    @field(1) task_id: string;
    @field(2) context_id: string;
    @field(3) artifact: Artifact;
    @field(4) append: boolean;
    @field(5) last_chunk: boolean;
    @field(6) metadata?: unknown;
  }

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