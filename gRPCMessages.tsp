// gRPC-specific message models
import "./models.tsp";

model GetPersonRequest {
  id: string;
}

model ListPersonsRequest {
  pageSize?: int32;
  pageToken?: string;
}

model ListPersonsResponse {
  persons: Person[];
  nextPageToken?: string;
}

model DeletePersonResponse {
  success: boolean;
}