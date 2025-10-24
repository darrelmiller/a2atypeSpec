import "@typespec/http";
import "./models.tsp";
import "./jsonRpcModels.tsp";
import "./jsonEnums.tsp";

using TypeSpec.Http;
using A2AModel;
using A2AEnums;

// A2A JSON-RPC service namespace
@service
namespace A2AJsonRpcApi {
  // Single JSON-RPC endpoint that handles all A2A methods
  // Methods supported:
  // - message/send
  // - message/stream
  // - tasks/get
  // - tasks/list
  // - tasks/cancel
  // - tasks/resubscribe
  // - agent/getAuthenticatedExtendedCard
  
  @route("/a2a/jsonrpc")
  @post
  op jsonRpcEndpoint(@body request: JsonRpcRequest<unknown>): JsonRpcResponse<unknown>;
  
  // Streaming endpoint for message/stream and tasks/resubscribe
  @route("/a2a/jsonrpc/stream")
  @post
  op jsonRpcStreamingEndpoint(@body request: JsonRpcRequest<unknown>): {
    @header("Content-Type") contentType: "text/event-stream";
    @body body: StreamResult;
  };
}