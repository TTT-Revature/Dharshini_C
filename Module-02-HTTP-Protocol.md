# Module 2 - HTTP Protocol

## 1. HTTP request and response
- HTTP is a protocol used for communication between browser/client and server.
- Request contains method, path, headers and sometimes body.
- Response contains status code, headers and sometimes body.
- Method tells what action client wants.
- Path tells which resource is requested.
- Headers give extra information about request or response.
- Body contains data sent between client and server.

## 2. HTTP methods
- GET - get/read data.
- POST - send data or create something.
- PUT - replace a complete resource.
- PATCH - update part of a resource.
- DELETE - delete a resource.
- HEAD - same as GET but response has no body.
- OPTIONS - asks which methods/options are supported.
- Safe means it should not change server data.
- Idempotent means repeating the same request has the same intended effect.

## 3. Status codes
- 1xx - information.
- 2xx - request successful. Example: 200 OK, 201 Created, 204 No Content.
- 3xx - redirect or use cached response. Example: 301, 302, 304.
- 4xx - client side error. Example: 400 Bad Request, 401 Unauthorized, 403 Forbidden, 404 Not Found.
- 5xx - server side error. Example: 500 Internal Server Error, 502 Bad Gateway, 503 Service Unavailable.

## 4. Content-Type, Accept and JSON
- Content-Type tells the format of the data being sent.
- Accept tells the server which response format client can accept.
- JSON is a common format for sending structured data.
- Example JSON:
```json
{
  "name": "Anu",
  "course": "Python"
}
```
- Content negotiation means client and server decide which format to use.

## 5. Cache-Control, ETag, cookies and statelessness
- Cache stores a copy of response to avoid downloading it again.
- Cache-Control tells browser/proxy how to cache a response.
- ETag is an identifier for a particular version of a resource.
- Conditional request checks whether resource changed.
- Cookie is small data stored in browser and sent with matching requests.
- Session is commonly used to maintain user login information.
- HTTP is stateless, so each request is independent by default.

## 6. Lab - inspect HTTP exchanges
- Use browser DevTools Network tab to inspect requests and responses.
- Use curl to send requests from terminal.
- HTTP/1.1 commonly uses separate requests over a TCP connection.
- HTTP/2 supports multiplexing multiple streams over one connection.
- HTTP/3 uses QUIC over UDP and supports faster connection handling in many cases.
