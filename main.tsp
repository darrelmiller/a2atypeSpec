import "@typespec/http";
import "./models.tsp";
import "./httpModels.tsp";

using TypeSpec.Http;

@TypeSpec.service(#{
  title: "Sample API",
})
namespace SampleApi;

@route("/hello")
@get
op sayHello(): string;

@route("/persons")
@get
op getPersons(): Person[];

@route("/persons/{id}")
@get
op getPerson(@path id: string): Person;

@route("/persons")
@post
op createPerson(@body person: Person): Person;
