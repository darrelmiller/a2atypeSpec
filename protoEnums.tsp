import "@typespec/protobuf";

using TypeSpec.Protobuf;

// Protobuf-compatible enums with integer values
// Used for gRPC transport - protobuf requires integer values and first value must be 0

namespace A2AEnums {
  // Core Task states for the A2A lifecycle - protobuf compatible
  enum TaskState {
    TASK_STATE_UNSPECIFIED: 0,
    TASK_STATE_SUBMITTED: 1,
    TASK_STATE_WORKING: 2,
    TASK_STATE_COMPLETED: 3,
    TASK_STATE_FAILED: 4,
    TASK_STATE_CANCELLED: 5,
    TASK_STATE_INPUT_REQUIRED: 6,
    TASK_STATE_REJECTED: 7,
    TASK_STATE_AUTH_REQUIRED: 8,
  }

  // Role enum for messages - protobuf compatible
  enum Role {
    USER: 0,
    AGENT: 1,
  }
}