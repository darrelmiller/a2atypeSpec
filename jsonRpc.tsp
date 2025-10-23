import "@typespec/http";
import "./models.tsp";
import "./jsonRpcModels.tsp";

using TypeSpec.Http;

// JSON-RPC service namespace
@TypeSpec.service(#{
  title: "JSON-RPC Person API",
})
namespace JsonRpcPersonApi {
  // Single JSON-RPC endpoint that handles all methods
  @route("/jsonrpc")
  @post
  op jsonRpc(@body request: JsonRpcRequest<unknown>): JsonRpcResponse<unknown>;
}