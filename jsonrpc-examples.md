# JSON-RPC Person API Examples

This file contains example JSON-RPC 2.0 requests for the Person API.

## List Persons
```json
{
  "jsonrpc": "2.0",
  "method": "listPersons",
  "params": {
    "pageSize": 10,
    "pageToken": "next-page-token"
  },
  "id": "list-1"
}
```

## Get Person by ID
```json
{
  "jsonrpc": "2.0",
  "method": "getPerson",
  "params": {
    "id": "person-123"
  },
  "id": "get-1"
}
```

## Create Person
```json
{
  "jsonrpc": "2.0",
  "method": "createPerson",
  "params": {
    "person": {
      "id": "person-456",
      "firstName": "John",
      "lastName": "Doe",
      "email": "john.doe@example.com",
      "age": 30,
      "dateOfBirth": "1993-01-01",
      "address": {
        "street": "123 Main St",
        "city": "Anytown",
        "state": "CA",
        "zipCode": "12345",
        "country": "USA"
      }
    }
  },
  "id": "create-1"
}
```

## Update Person
```json
{
  "jsonrpc": "2.0",
  "method": "updatePerson",
  "params": {
    "person": {
      "id": "person-456",
      "firstName": "John",
      "lastName": "Smith",
      "email": "john.smith@example.com",
      "age": 31,
      "dateOfBirth": "1993-01-01",
      "address": {
        "street": "456 Oak Ave",
        "city": "Newtown",
        "state": "CA",
        "zipCode": "54321",
        "country": "USA"
      }
    }
  },
  "id": "update-1"
}
```

## Delete Person
```json
{
  "jsonrpc": "2.0",
  "method": "deletePerson",
  "params": {
    "id": "person-456"
  },
  "id": "delete-1"
}
```

## Example Response (Success)
```json
{
  "jsonrpc": "2.0",
  "result": {
    "id": "person-123",
    "firstName": "John",
    "lastName": "Doe",
    "email": "john.doe@example.com",
    "age": 30,
    "dateOfBirth": "1993-01-01",
    "address": {
      "street": "123 Main St",
      "city": "Anytown",
      "state": "CA",
      "zipCode": "12345",
      "country": "USA"
    }
  },
  "id": "get-1"
}
```

## Example Response (Error)
```json
{
  "jsonrpc": "2.0",
  "error": {
    "code": -32602,
    "message": "Invalid params",
    "data": "Person ID is required"
  },
  "id": "get-1"
}
```