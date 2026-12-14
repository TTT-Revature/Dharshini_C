# Module 5 - REST API Design and Testing

## 1. REST architectural constraints
- REST means Representational State Transfer.
- REST is an architectural style used to design web APIs.
- Client and server are separate.
- Stateless means server does not depend on previous request data being remembered automatically.
- Each request should contain the information needed to process it.
- Caching allows responses to be reused when appropriate.
- Uniform interface means APIs follow a consistent way to access resources.

## 2. Resource modeling, URI design and HTTP methods
- API works with resources such as users, products and orders.
- URI is used to identify a resource.
- Example: `/api/products/10`
- Collection example: `/api/products`
- GET is used to read.
- POST is used to create.
- PUT is used to replace.
- PATCH is used to partially update.
- DELETE is used to remove.
- Resource names are usually written as nouns.

## 3. Validation, status codes and errors
- Validation checks whether input data is correct.
- Example: name should not be empty and price should be a valid number.
- Invalid input should return a suitable error response.
- 200 means success.
- 201 means resource created.
- 400 means bad request.
- 401 means authentication is required or invalid.
- 403 means access is not allowed.
- 404 means resource not found.
- 500 means server error.
- Error response should have a consistent structure and useful message.

## 4. Filtering, sorting, pagination and versioning
- Filtering returns only matching records.
- Example: `/api/products?category=books`
- Sorting arranges records.
- Example: `/api/products?sort=price`
- Pagination divides large results into smaller pages.
- Example: `/api/products?page=2&limit=10`
- Versioning helps make API changes without breaking old clients.
- Example: `/api/v1/products`
- Backward compatibility means older clients can continue working after updates.

## 5. Authentication, authorization and API contracts
- Authentication checks who the user is.
- Authorization checks what the user is allowed to do.
- API key is a key used by a client to access an API.
- Bearer token is sent in the Authorization header.
- Example: `Authorization: Bearer <token>`
- OpenAPI is a format used to describe API endpoints, inputs and responses.
- API documentation helps developers understand and test the API.

## 6. Lab - test a CRUD API
- CRUD means Create, Read, Update and Delete.
- Use curl or Postman to test API endpoints.
- Test GET, POST, PUT/PATCH and DELETE requests.
- Try invalid input and check the error response.
- Test pagination using page and limit parameters.
- Check status codes and response body for each request.
