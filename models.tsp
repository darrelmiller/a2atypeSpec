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
  @message
  model TaskStatus {
    @field(1) state: A2AEnums.TaskState;
    @field(2) update?: Message;
    @field(3) timestamp?: string; // ISO 8601 timestamp string for protobuf compatibility
  }

  // Task object - the fundamental unit of work in A2A
  @message
  model Task {
    @pattern("^[a-fA-F0-9-]+$")
    @field(1) id: string;
    
    @pattern("^[a-fA-F0-9-]+$")
    @field(2) context_id: string;
    
    @field(3) status: TaskStatus;
    @field(4) artifacts?: Artifact[];
    @field(5) history?: Message[];
    @field(6) metadata?: string; // JSON-encoded metadata for protobuf compatibility
  }

  // Part objects for message content
  // For protobuf: using oneof pattern instead of discriminated union
  @message
  model Part {
    @field(1) text?: TextPart;
    @field(2) file?: FilePart;
    @field(3) data?: DataPart;
  }

  @message
  model TextPart {
    @field(1) text: string;
    @field(2) metadata?: string; // JSON-encoded metadata for protobuf compatibility
  }

  @message
  model FilePart {
    @field(1) file_with_uri?: string;
    @field(2) file_with_bytes?: bytes;
    @field(3) mime_type?: string;
    @field(4) name?: string;
    @field(5) metadata?: string; // JSON-encoded metadata for protobuf compatibility
  }

  @message
  model DataPart {
    @field(1) data: string; // JSON-encoded data for protobuf compatibility
    @field(2) metadata?: string; // JSON-encoded metadata for protobuf compatibility
  }

  // Message object for communication
  @message
  model Message {
    @pattern("^[a-fA-F0-9-]+$")
    @field(1) message_id: string;
    
    @pattern("^[a-fA-F0-9-]+$")
    @field(2) context_id?: string;
    
    @pattern("^[a-fA-F0-9-]+$")
    @field(3) task_id?: string;
    
    @field(4) role: A2AEnums.Role;
    @field(5) parts: Part[];
    @field(6) metadata?: string; // JSON-encoded metadata for protobuf compatibility
    @field(7) extensions?: string[];
    @field(8) reference_task_ids?: string[];
  }

  // Artifact object for task results
  @message
  model Artifact {
    @pattern("^[a-fA-F0-9-]+$")
    @field(1) artifact_id: string;
    
    @field(2) name: string;
    @field(3) description?: string;
    @field(4) parts: Part[];
    @field(5) metadata?: string; // JSON-encoded metadata for protobuf compatibility
    @field(6) extensions?: string[];
  }

  // Configuration for send message requests
  @message
  model MessageSendConfiguration {
    @field(1) accepted_output_modes?: string[];
    @field(2) history_length?: int32;
    @field(3) blocking?: boolean;
  }

  // Streaming events
  @message
  model TaskStatusUpdateEvent {
    @pattern("^[a-fA-F0-9-]+$")
    @field(1) task_id: string;
    
    @pattern("^[a-fA-F0-9-]+$")
    @field(2) context_id: string;
    
    @field(3) status: TaskStatus;
    @field(4) final: boolean;
    @field(5) metadata?: string; // JSON-encoded metadata for protobuf compatibility
  }

  @message
  model TaskArtifactUpdateEvent {
    @pattern("^[a-fA-F0-9-]+$")
    @field(1) task_id: string;
    
    @pattern("^[a-fA-F0-9-]+$")
    @field(2) context_id: string;
    
    @field(3) artifact: Artifact;
    @field(4) append: boolean;
    @field(5) last_chunk: boolean;
    @field(6) metadata?: string; // JSON-encoded metadata for protobuf compatibility
  }

  // Agent Card models for discovery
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

  // Task listing parameters
  @message
  model TaskListFilter {
    @pattern("^[a-fA-F0-9-]+$")
    @field(1) context_id?: string;
    
    @field(2) status?: A2AEnums.TaskState;
    @field(3) page_size?: int32 = 50;
    @field(4) page_token?: string;
    @field(5) history_length?: int32 = 0;
    @field(6) last_updated_after?: string; // ISO 8601 timestamp string for protobuf compatibility
    @field(7) include_artifacts?: boolean = false;
  }

  @message
  model TaskListResponse {
    @field(1) tasks: Task[];
    @field(2) next_page_token?: string;
    @field(3) total_size?: int32;
  }
}