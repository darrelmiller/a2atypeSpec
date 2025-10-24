import "@typespec/protobuf";
import "./models.tsp";
import "./protoEnums.tsp";
import "./gRPCMessages.tsp";

using TypeSpec.Protobuf;
using A2AModel;
using A2AEnums;

@package({
  name: "a2a.v1",
})
namespace A2AProtobuf {
  // Protobuf decorators applied to models from models.tsp using @@ syntax
  @@message(A2AModel.TaskStatus);
  @@field(A2AModel.TaskStatus.state, 1);
  @@field(A2AModel.TaskStatus.update, 2);
  @@field(A2AModel.TaskStatus.timestamp, 3);

  @@message(A2AModel.Task);
  @@field(A2AModel.Task.id, 1);
  @@field(A2AModel.Task.context_id, 2);
  @@field(A2AModel.Task.status, 3);
  @@field(A2AModel.Task.artifacts, 4);
  @@field(A2AModel.Task.history, 5);
  @@field(A2AModel.Task.metadata, 6);

  @@message(A2AModel.Part);
  @@field(A2AModel.Part.text, 1);
  @@field(A2AModel.Part.file, 2);
  @@field(A2AModel.Part.data, 3);

  @@message(A2AModel.TextPart);
  @@field(A2AModel.TextPart.text, 1);
  @@field(A2AModel.TextPart.metadata, 2);

  @@message(A2AModel.FilePart);
  @@field(A2AModel.FilePart.file_with_uri, 1);
  @@field(A2AModel.FilePart.file_with_bytes, 2);
  @@field(A2AModel.FilePart.mime_type, 3);
  @@field(A2AModel.FilePart.name, 4);
  @@field(A2AModel.FilePart.metadata, 5);

  @@message(A2AModel.DataPart);
  @@field(A2AModel.DataPart.data, 1);
  @@field(A2AModel.DataPart.metadata, 2);

  @@message(A2AModel.Message);
  @@field(A2AModel.Message.message_id, 1);
  @@field(A2AModel.Message.context_id, 2);
  @@field(A2AModel.Message.task_id, 3);
  @@field(A2AModel.Message.role, 4);
  @@field(A2AModel.Message.parts, 5);
  @@field(A2AModel.Message.metadata, 6);
  @@field(A2AModel.Message.extensions, 7);
  @@field(A2AModel.Message.reference_task_ids, 8);

  @@message(A2AModel.Artifact);
  @@field(A2AModel.Artifact.artifact_id, 1);
  @@field(A2AModel.Artifact.name, 2);
  @@field(A2AModel.Artifact.description, 3);
  @@field(A2AModel.Artifact.parts, 4);
  @@field(A2AModel.Artifact.metadata, 5);
  @@field(A2AModel.Artifact.extensions, 6);

  @@message(A2AModel.MessageSendConfiguration);
  @@field(A2AModel.MessageSendConfiguration.accepted_output_modes, 1);
  @@field(A2AModel.MessageSendConfiguration.history_length, 2);
  @@field(A2AModel.MessageSendConfiguration.blocking, 3);

  @@message(A2AModel.TaskStatusUpdateEvent);
  @@field(A2AModel.TaskStatusUpdateEvent.task_id, 1);
  @@field(A2AModel.TaskStatusUpdateEvent.context_id, 2);
  @@field(A2AModel.TaskStatusUpdateEvent.status, 3);
  @@field(A2AModel.TaskStatusUpdateEvent.final, 4);
  @@field(A2AModel.TaskStatusUpdateEvent.metadata, 5);

  @@message(A2AModel.TaskArtifactUpdateEvent);
  @@field(A2AModel.TaskArtifactUpdateEvent.task_id, 1);
  @@field(A2AModel.TaskArtifactUpdateEvent.context_id, 2);
  @@field(A2AModel.TaskArtifactUpdateEvent.artifact, 3);
  @@field(A2AModel.TaskArtifactUpdateEvent.append, 4);
  @@field(A2AModel.TaskArtifactUpdateEvent.last_chunk, 5);
  @@field(A2AModel.TaskArtifactUpdateEvent.metadata, 6);

  @@message(A2AModel.AgentProvider);
  @@field(A2AModel.AgentProvider.url, 1);
  @@field(A2AModel.AgentProvider.organization, 2);

  @@message(A2AModel.AgentCapabilities);
  @@field(A2AModel.AgentCapabilities.streaming, 1);
  @@field(A2AModel.AgentCapabilities.push_notifications, 2);
  @@field(A2AModel.AgentCapabilities.state_transition_history, 3);

  @@message(A2AModel.AgentSkill);
  @@field(A2AModel.AgentSkill.id, 1);
  @@field(A2AModel.AgentSkill.name, 2);
  @@field(A2AModel.AgentSkill.description, 3);
  @@field(A2AModel.AgentSkill.tags, 4);
  @@field(A2AModel.AgentSkill.examples, 5);
  @@field(A2AModel.AgentSkill.input_modes, 6);
  @@field(A2AModel.AgentSkill.output_modes, 7);

  @@message(A2AModel.AgentInterface);
  @@field(A2AModel.AgentInterface.url, 1);
  @@field(A2AModel.AgentInterface.transport, 2);

  @@message(A2AModel.AgentCard);
  @@field(A2AModel.AgentCard.protocol_version, 1);
  @@field(A2AModel.AgentCard.name, 2);
  @@field(A2AModel.AgentCard.description, 3);
  @@field(A2AModel.AgentCard.url, 4);
  @@field(A2AModel.AgentCard.preferred_transport, 5);
  @@field(A2AModel.AgentCard.additional_interfaces, 6);
  @@field(A2AModel.AgentCard.provider, 7);
  @@field(A2AModel.AgentCard.version, 8);
  @@field(A2AModel.AgentCard.documentation_url, 9);
  @@field(A2AModel.AgentCard.capabilities, 10);
  @@field(A2AModel.AgentCard.default_input_modes, 11);
  @@field(A2AModel.AgentCard.default_output_modes, 12);
  @@field(A2AModel.AgentCard.skills, 13);
  @@field(A2AModel.AgentCard.supports_authenticated_extended_card, 14);
  @@field(A2AModel.AgentCard.icon_url, 15);

  @@message(A2AModel.TaskListFilter);
  @@field(A2AModel.TaskListFilter.context_id, 1);
  @@field(A2AModel.TaskListFilter.status, 2);
  @@field(A2AModel.TaskListFilter.page_size, 3);
  @@field(A2AModel.TaskListFilter.page_token, 4);
  @@field(A2AModel.TaskListFilter.history_length, 5);
  @@field(A2AModel.TaskListFilter.last_updated_after, 6);
  @@field(A2AModel.TaskListFilter.include_artifacts, 7);

  @@message(A2AModel.TaskListResponse);
  @@field(A2AModel.TaskListResponse.tasks, 1);
  @@field(A2AModel.TaskListResponse.next_page_token, 2);
  @@field(A2AModel.TaskListResponse.total_size, 3);

  // Protobuf versions of A2A models with field decorators
  // 
  // ARCHITECTURAL NOTE: Model duplication is required here due to TypeSpec protobuf emitter constraints.
  // The protobuf emitter requires all models referenced within a @package namespace to have protobuf 
  // decorators (@message, @field). Since our shared models in models.tsp serve multiple transports 
  // (REST/gRPC/JSON-RPC), they cannot have protobuf-specific decorators without breaking other emitters.
  // 
  // Additional protobuf-specific requirements:
  // - oneof instead of discriminated unions for complex types
  // - string timestamps instead of utcDateTime for protobuf compatibility
  // - explicit field numbering for wire format stability

  // Use the protobuf-compatible enums from protoEnums.tsp
  alias TaskState = A2AEnums.TaskState;
  alias Role = A2AEnums.Role;

  // All core models are defined in models.tsp with protobuf decorators
  // The models.tsp namespace is already configured as a protobuf package

  // Request/Response messages are defined in gRPCMessages.tsp

  // A2A gRPC service definition
  @Protobuf.service
  interface A2AService {
    SendMessage(...SendMessageRequest): SendMessageResponse;
    // Note: Streaming will be handled in the actual proto generation
    SendStreamingMessage(...SendMessageRequest): StreamResponse;
    GetTask(...GetTaskRequest): Task;
    ListTasks(...ListTasksRequest): ListTasksResponse;
    CancelTask(...CancelTaskRequest): Task;
    // Note: Streaming will be handled in the actual proto generation  
    TaskResubscription(...TaskResubscriptionRequest): StreamResponse;
    GetAgentCard(...GetAgentCardRequest): AgentCard;
  }
}