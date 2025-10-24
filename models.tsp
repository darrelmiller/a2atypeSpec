import "@typespec/http";
import "@typespec/protobuf";

using TypeSpec.Protobuf;

// Shared A2A Protocol models across all transports
// Note: Enums are defined separately in jsonEnums.tsp and protoEnums.tsp 
// to handle different value type requirements for different transports
// Protobuf decorators are included here but ignored by HTTP/JSON-RPC emitters
@package({
  name: "a2a.v1.models",
})
namespace A2AModel {

  // TaskStatus container
  model TaskStatus {
    state: A2AEnums.TaskState;
    update?: Message;
    timestamp?: string; // ISO 8601 timestamp string for protobuf compatibility
  }

  // Task object - the fundamental unit of work in A2A
  model Task {
    @pattern("^[a-fA-F0-9-]+$")
    id: string;

    @pattern("^[a-fA-F0-9-]+$")
    context_id: string;

    status: TaskStatus;
    artifacts?: Artifact[];
    history?: Message[];
    metadata?: string; // JSON-encoded metadata for protobuf compatibility
  }

  // Part objects for message content
  // For protobuf: using oneof pattern instead of discriminated union
  model Part {
    text?: TextPart;
    file?: FilePart;
    data?: DataPart;
  }

  model TextPart {
    text: string;
    metadata?: string; // JSON-encoded metadata for protobuf compatibility
  }

  model FilePart {
    file_with_uri?: string;
    file_with_bytes?: bytes;
    mime_type?: string;
    name?: string;
    metadata?: string; // JSON-encoded metadata for protobuf compatibility
  }

  model DataPart {
    data: string; // JSON-encoded data for protobuf compatibility
    metadata?: string; // JSON-encoded metadata for protobuf compatibility
  }

  // Message object for communication
  model Message {
    @pattern("^[a-fA-F0-9-]+$")
    message_id: string;

    @pattern("^[a-fA-F0-9-]+$")
    context_id?: string;

    @pattern("^[a-fA-F0-9-]+$")
    task_id?: string;

    role: A2AEnums.Role;
    parts: Part[];
    metadata?: string; // JSON-encoded metadata for protobuf compatibility
    extensions?: string[];
    reference_task_ids?: string[];
  }

  // Artifact object for task results
  model Artifact {
    @pattern("^[a-fA-F0-9-]+$")
    artifact_id: string;

    name: string;
    description?: string;
    parts: Part[];
    metadata?: string; // JSON-encoded metadata for protobuf compatibility
    extensions?: string[];
  }

  // Configuration for send message requests
  model MessageSendConfiguration {
    accepted_output_modes?: string[];
    history_length?: int32;
    blocking?: boolean;
  }

  // Streaming events
  model TaskStatusUpdateEvent {
    @pattern("^[a-fA-F0-9-]+$")
    task_id: string;
    
    @pattern("^[a-fA-F0-9-]+$")
    context_id: string;
    
    status: TaskStatus;
    final: boolean;
    metadata?: string; // JSON-encoded metadata for protobuf compatibility
  }

  model TaskArtifactUpdateEvent {
    @pattern("^[a-fA-F0-9-]+$")
    task_id: string;
    
    @pattern("^[a-fA-F0-9-]+$")
    context_id: string;
    
    artifact: Artifact;
    append: boolean;
    last_chunk: boolean;
    metadata?: string; // JSON-encoded metadata for protobuf compatibility
  }

  // Agent Card models for discovery
  model AgentProvider {
    url: string;
    organization: string;
  }

  model AgentCapabilities {
    streaming: boolean;
    push_notifications: boolean;
    state_transition_history: boolean;
  }

  model AgentSkill {
    id: string;
    name: string;
    description: string;
    tags?: string[];
    examples?: string[];
    input_modes?: string[];
    output_modes?: string[];
  }

  model AgentInterface {
    url: string;
    transport: string;
  }

  model AgentCard {
    protocol_version: string;
    name: string;
    description: string;
    url: string;
    preferred_transport?: string;
    additional_interfaces?: AgentInterface[];
    provider: AgentProvider;
    version: string;
    documentation_url?: string;
    capabilities: AgentCapabilities;
    default_input_modes?: string[];
    default_output_modes?: string[];
    skills?: AgentSkill[];
    supports_authenticated_extended_card?: boolean;
    icon_url?: string;
  }

  // Task listing parameters
  model TaskListFilter {
    @pattern("^[a-fA-F0-9-]+$")
    context_id?: string;
    
    status?: A2AEnums.TaskState;
    page_size?: int32 = 50;
    page_token?: string;
    history_length?: int32 = 0;
    last_updated_after?: string; // ISO 8601 timestamp string for protobuf compatibility
    include_artifacts?: boolean = false;
  }

  model TaskListResponse {
    tasks: Task[];
    next_page_token?: string;
    total_size?: int32;
  }
}