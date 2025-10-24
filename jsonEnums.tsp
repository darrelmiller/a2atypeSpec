// JSON/HTTP-compatible enums with string values
// Used for REST API and JSON-RPC transports

namespace A2AEnums {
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
}