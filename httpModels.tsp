import "./models.tsp";

// HTTP/REST API specific request/response models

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