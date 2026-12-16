# Module 4 - SMTP, RPC and SOAP Essentials

## 1. SMTP essentials
- SMTP means Simple Mail Transfer Protocol.
- It is used to send emails from client to mail server and between mail servers.
- Email client examples: Outlook and Thunderbird.
- Submission server accepts outgoing email from the user.
- Mail relays transfer email towards the receiver's mail server.
- Receiver can read email using services/protocols like IMAP or POP3.

## 2. SMTP workflow and security
- EHLO introduces the client to the SMTP server and checks supported features.
- MAIL FROM gives the sender address for the email envelope.
- RCPT TO gives the receiver address.
- DATA is used to send the email content.
- Server response codes tell whether each step is accepted.
- TLS protects SMTP communication.
- Backend credentials should be stored safely and not directly inside source code.

## 3. RPC essentials
- RPC means Remote Procedure Call.
- It allows one application to call a function running on another system.
- Client stub prepares the request and handles the response.
- Server side receives the request and calls the required function.
- Serialization converts data into a format that can be sent through network.
- Deserialization converts received data back into usable data.
- Request and response contract defines the input and output format.

## 4. JSON-RPC and gRPC
- JSON-RPC is an RPC protocol that uses JSON messages.
- It contains method name, parameters and request ID.
- gRPC is an RPC framework used for communication between services.
- gRPC commonly uses Protocol Buffers and HTTP/2.
- Protocol Buffers define the structure of messages in a `.proto` file.
- Unary call has one request and one response.
- Streaming allows multiple messages to be sent during one call.

## 5. SOAP essentials
- SOAP means Simple Object Access Protocol.
- It is a protocol for exchanging structured messages using XML.
- SOAP Envelope is the main outer element.
- Header contains extra information like authentication.
- Body contains the actual request or response.
- Fault contains error information.
- WSDL describes the web service operations and message structure.

## 6. Lab - SMTP, RPC and SOAP
- Use an SMTP sandbox to test sending an email.
- Inspect SMTP commands and server responses.
- Check sample JSON-RPC request and response.
- Inspect a SOAP XML request and response.
- REST is commonly resource-based and uses HTTP methods.
- SOAP uses a defined XML message structure and service contract.
