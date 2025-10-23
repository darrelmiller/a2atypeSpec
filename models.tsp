// Shared models used by both REST API and gRPC services

model Person {
  id: string;
  firstName: string;
  lastName: string;
  email: string;
  age?: int32;
  dateOfBirth?: string; // ISO 8601 date string for REST, will be handled differently in gRPC
  address?: Address;
}

model Address {
  street: string;
  city: string;
  state: string;
  zipCode: string;
  country: string;
}