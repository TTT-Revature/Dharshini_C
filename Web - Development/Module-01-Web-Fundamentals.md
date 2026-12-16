# Module 1 - Web Fundamentals

## 1. Internet vs World Wide Web
- Internet is a global network connecting computers and devices.
- World Wide Web is a service that works using the internet.
- Websites and web pages are part of the WWW.
- Client is the user side and server provides the requested data.
- Frontend is what user sees. Backend handles logic and database work.

## 2. URLs, domains, DNS, IP, ports and hosting
- URL is the address used to access a resource on the web.
- Example: `https://example.com/about`
- Domain is the readable name of a website.
- DNS converts domain names into IP addresses.
- IP address identifies a device or server in a network.
- Port identifies which application/service should receive the data.
- Hosting means keeping website files and application on a server so users can access it.

## 3. TCP vs UDP and network stack
- TCP provides reliable and ordered data transfer.
- It checks delivery and retransmits missing data.
- UDP is faster and does not guarantee delivery or order.
- HTTP is used for web communication.
- SMTP is used to send emails.
- RPC is used to call a function or service on another system.
- These protocols work at the application layer.

## 4. Browser request lifecycle
1. User enters a URL in the browser.
2. Browser uses DNS to find the server IP.
3. Browser establishes a connection with the server.
4. It sends an HTTP request.
5. Server processes it and sends a response.
6. Browser reads HTML, CSS, JavaScript and images.
7. Browser renders the page on screen.

## 5. Development setup
- Code editor is used to write code. Example: VS Code.
- Project folder keeps related files in one place.
- Local server runs the website on our own computer.
- `localhost` refers to our own computer.
- Browser DevTools helps inspect HTML, CSS, console errors and network requests.

## 6. Lab - trace a page load
- Open a website in browser.
- Open DevTools using F12.
- Go to Network tab and reload the page.
- Check the requests for HTML document, CSS file, JavaScript file and images.
- Check status code, request URL, type and response time.
