import "./models.tsp";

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

// JSON-RPC method parameter models
model GetPersonParams {
  id: string;
}

model ListPersonsParams {
  pageSize?: int32;
  pageToken?: string;
}

model CreatePersonParams {
  person: Person;
}

model UpdatePersonParams {
  person: Person;
}

model DeletePersonParams {
  id: string;
}

// JSON-RPC response models
model ListPersonsResult {
  persons: Person[];
  nextPageToken?: string;
}

model DeletePersonResult {
  success: boolean;
}