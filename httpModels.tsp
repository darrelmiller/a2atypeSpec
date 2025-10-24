import "@typespec/http";
import "./models.tsp";
import "./jsonEnums.tsp";

// HTTP/REST API specific request/response models for A2A protocol

using TypeSpec.Http;
using A2AModel;
using A2AEnums;

// Send Message Operation
model SendMessageRequest {
  message: Message;
  configuration?: MessageSendConfiguration;
  metadata?: Record<unknown>;
}

model SendMessageResponse {
  task?: Task;
  message?: Message;
}

// Task Operations
model GetTaskRequest {
  @path
  id: string;
  
  @query
  history_length?: int32;
}

model CancelTaskRequest {
  @path
  id: string;
}

// Task List Operation
model ListTasksRequest {
  @query
  context_id?: string;
  
  @query
  status?: A2AEnums.TaskState;
  
  @query
  page_size?: int32 = 50;
  
  @query
  page_token?: string;
  
  @query
  history_length?: int32 = 0;
  
  @query
  last_updated_after?: utcDateTime;
  
  @query
  include_artifacts?: boolean = false;
}

// Streaming Events for SSE
model StreamingTaskResponse {
  task?: Task;
  message?: Message;
  status_update?: TaskStatusUpdateEvent;
  artifact_update?: TaskArtifactUpdateEvent;
}

// Error Response Model
model A2AError {
  code: string;
  message: string;
  details?: Record<unknown>;
}

model ErrorResponse {
  error: A2AError;
}