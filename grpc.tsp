import "@typespec/protobuf";
import "./models.tsp";

using TypeSpec.Protobuf;

@package({
  name: "person.v1",
})
namespace PersonAPI {
  // Copy shared models into the protobuf package namespace with decorators
  @message
  model Person {
    @field(1) id: string;
    @field(2) firstName: string;
    @field(3) lastName: string;
    @field(4) email: string;
    @field(5) age?: int32;
    @field(6) dateOfBirth?: string;
    @field(7) address?: Address;
  }

  @message
  model Address {
    @field(1) street: string;
    @field(2) city: string;
    @field(3) state: string;
    @field(4) zipCode: string;
    @field(5) country: string;
  }

  @message
  model GetPersonRequest {
    @field(1) id: string;
  }

  @message
  model ListPersonsRequest {
    @field(1) pageSize?: int32;
    @field(2) pageToken?: string;
  }

  @message
  model ListPersonsResponse {
    @field(1) persons: Person[];
    @field(2) nextPageToken?: string;
  }

  @message
  model DeletePersonResponse {
    @field(1) success: boolean;
  }

  // gRPC service definition
  @Protobuf.service
  interface PersonService {
    ListPersons(...ListPersonsRequest): ListPersonsResponse;
    GetPerson(...GetPersonRequest): Person;
    CreatePerson(...Person): Person;
    UpdatePerson(...Person): Person;
    DeletePerson(...GetPersonRequest): DeletePersonResponse;
  }
}