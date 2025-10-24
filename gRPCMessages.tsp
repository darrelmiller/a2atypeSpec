import "@typespec/protobuf";
import "./models.tsp";
import "./protoEnums.tsp";
  
using TypeSpec.Protobuf;
using A2AModel;
using A2AEnums;

// This file extends the A2AProtobuf namespace with gRPC-specific request/response messages
// Import this file from grpc.tsp after the core models are defined

namespace A2AProtobuf {
  // gRPC Service Request/Response Messages
  // These models reference the core protobuf models defined in grpc.tsp
  
  @message
  model SendMessageRequest {
    @field(1) message: Message;
    @field(2) configuration?: MessageSendConfiguration;
    @field(3) metadata?: unknown;
  }

  @message
  model SendMessageResponse {
    @field(1) task?: Task;
    @field(2) message?: Message;
  }

  @message
  model GetTaskRequest {
    @field(1) name: string; // Resource name: tasks/{task_id}
    @field(2) history_length?: int32;
  }

  @message
  model ListTasksRequest {
    @field(1) context_id?: string;
    @field(2) status?: A2AEnums.TaskState;
    @field(3) page_size?: int32;
    @field(4) page_token?: string;
    @field(5) history_length?: int32;
    @field(6) last_updated_time?: string; // ISO 8601 timestamp string for protobuf
    @field(7) include_artifacts?: boolean;
  }

  @message
  model ListTasksResponse {
    @field(1) tasks: Task[];
    @field(2) next_page_token?: string;
    @field(3) total_size?: int32;
  }

  @message
  model CancelTaskRequest {
    @field(1) name: string; // Resource name: tasks/{task_id}
  }

  @message
  model TaskResubscriptionRequest {
    @field(1) name: string; // Resource name: tasks/{task_id}
  }

  @message
  model GetAgentCardRequest {
    // Empty - for consistency
  }

  @message
  model StreamResponse {
    @field(1) task?: Task;
    @field(2) message?: Message;
    @field(3) status_update?: TaskStatusUpdateEvent;
    @field(4) artifact_update?: TaskArtifactUpdateEvent;
  }
}