import "@typespec/http";
import "./models.tsp";
import "./httpModels.tsp";
import "./jsonEnums.tsp";

using TypeSpec.Http;
using A2AModel;
using A2AEnums;

// A2A Agent API Service
// Implements the A2A Protocol for HTTP/REST transport
@service
namespace A2AApi;

// Core A2A Protocol Operations for HTTP/REST Transport

@route("/v1/message:send")
@post
op sendMessage(@body request: SendMessageRequest): SendMessageResponse | ErrorResponse;

@route("/v1/message:stream")
@post
op streamMessage(@body request: SendMessageRequest): {
  @header("Content-Type") contentType: "text/event-stream";
  @body body: StreamingTaskResponse;
} | ErrorResponse;

@route("/v1/tasks/{id}")
@get
op getTask(@path id: string, @query history_length?: int32): Task | ErrorResponse;

@route("/v1/tasks")
@get
op listTasks(
  @query context_id?: string,
  @query status?: TaskState,
  @query page_size?: int32,
  @query page_token?: string,
  @query history_length?: int32,
  @query last_updated_after?: utcDateTime,
  @query include_artifacts?: boolean
): TaskListResponse | ErrorResponse;

@route("/v1/tasks/{id}:cancel")
@post
op cancelTask(@path id: string): Task | ErrorResponse;

@route("/v1/tasks/{id}:resubscribe")
@post
op resubscribeToTask(@path id: string): {
  @header("Content-Type") contentType: "text/event-stream";
  @body body: StreamingTaskResponse;
} | ErrorResponse;

@route("/v1/card")
@get
op getAgentCard(): AgentCard | ErrorResponse;
