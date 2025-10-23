import "@typespec/http";

// Shared A2A Protocol models across all transports
namespace A2AModel {
  // Core Task states for the A2A lifecycle
  enum TaskState {
    TASK_STATE_UNSPECIFIED: "UNSPECIFIED",
    TASK_STATE_SUBMITTED: "SUBMITTED",
    TASK_STATE_WORKING: "WORKING",
    TASK_STATE_COMPLETED: "COMPLETED",
    TASK_STATE_FAILED: "FAILED",
    TASK_STATE_CANCELLED: "CANCELLED",
    TASK_STATE_INPUT_REQUIRED: "INPUT_REQUIRED",
    TASK_STATE_REJECTED: "REJECTED",
    TASK_STATE_AUTH_REQUIRED: "AUTH_REQUIRED",
  }

  // Role enum for messages
  enum Role {
    USER: "user",
    AGENT: "agent",
  }

  // TaskStatus container
  model TaskStatus {
    state: TaskState;
    update?: Message;
    timestamp?: utcDateTime;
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
    metadata?: Record<unknown>;
  }

  // Part objects for message content - using inheritance pattern
  @discriminator("type")
  model Part {
    type: string;
    metadata?: Record<unknown>;
  }

  model TextPart extends Part {
    type: "text";
    text: string;
  }

  model FilePart extends Part {
    type: "file";
    file_with_uri?: string;
    file_with_bytes?: bytes;
    mime_type?: string;
    name?: string;
  }

  model DataPart extends Part {
    type: "data";
    data: Record<unknown>;
  }

  // Message object for communication
  model Message {
    @pattern("^[a-fA-F0-9-]+$")
    message_id: string;
    
    @pattern("^[a-fA-F0-9-]+$")
    context_id?: string;
    
    @pattern("^[a-fA-F0-9-]+$")
    task_id?: string;
    
    role: Role;
    parts: Part[];
    metadata?: Record<unknown>;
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
    metadata?: Record<unknown>;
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
    metadata?: Record<unknown>;
  }

  model TaskArtifactUpdateEvent {
    @pattern("^[a-fA-F0-9-]+$")
    task_id: string;
    
    @pattern("^[a-fA-F0-9-]+$")
    context_id: string;
    
    artifact: Artifact;
    append: boolean;
    last_chunk: boolean;
    metadata?: Record<unknown>;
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
    
    status?: TaskState;
    page_size?: int32 = 50;
    page_token?: string;
    history_length?: int32 = 0;
    last_updated_after?: utcDateTime;
    include_artifacts?: boolean = false;
  }

  model TaskListResponse {
    tasks: Task[];
    next_page_token?: string;
    total_size?: int32;
  }
}