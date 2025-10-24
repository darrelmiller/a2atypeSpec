import "./models.tsp";
import "./jsonEnums.tsp";

using A2AModel;
using A2AEnums;

// JSON-RPC 2.0 specification models
model JsonRpcRequest<T> {
  jsonrpc: "2.0";
  method: string;
  params?: T;
  id: string | int32;
}

model JsonRpcResponse<T> {
  jsonrpc: "2.0";
  result?: T;
  error?: JsonRpcError;
  id: string | int32 | null;
}

model JsonRpcError {
  code: int32;
  message: string;
  data?: unknown;
}

model JsonRpcNotification<T> {
  jsonrpc: "2.0";
  method: string;
  params?: T;
}

// A2A JSON-RPC method parameter models
model MessageSendParams {
  message: Message;
  configuration?: MessageSendConfiguration;
  metadata?: Record<unknown>;
}

model MessageStreamParams {
  message: Message;
  configuration?: MessageSendConfiguration;
  metadata?: Record<unknown>;
}

model TaskGetParams {
  id: string;
  history_length?: int32;
}

model TaskCancelParams {
  id: string;
}

model TaskResubscribeParams {
  id: string;
}

model TaskListParams {
  context_id?: string;
  status?: A2AEnums.TaskState;
  page_size?: int32 = 50;
  page_token?: string;
  history_length?: int32 = 0;
  last_updated_after?: utcDateTime;
  include_artifacts?: boolean = false;
}

// A2A JSON-RPC result models
model MessageSendResult {
  task?: Task;
  message?: Message;
}

model TaskListResult extends TaskListResponse {
  // Extends the shared TaskListResponse from models.tsp
}

// Streaming response for JSON-RPC (SSE)
model StreamResult {
  task?: Task;
  message?: Message;
  status_update?: TaskStatusUpdateEvent;
  artifact_update?: TaskArtifactUpdateEvent;
}