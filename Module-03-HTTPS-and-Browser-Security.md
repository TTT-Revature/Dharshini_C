# Module 3 - HTTPS and Browser Security

## 1. HTTPS and TLS
- HTTPS means HTTP communication protected using TLS.
- TLS provides encryption, integrity and server authentication.
- Encryption helps prevent others from reading the data.
- Integrity helps detect if data was changed.
- Server authentication helps confirm that we connected to the correct website.

## 2. TLS handshake and certificates
- TLS handshake happens before protected data is exchanged.
- Client and server agree on security settings and create shared session keys.
- Server sends its digital certificate.
- Certificate contains website identity and public key information.
- Certificate Authority (CA) is an organization trusted to issue certificates.
- Browser checks the certificate and its trust chain.

## 3. Certificate provisioning, renewal, redirects and HSTS
- Website owner gets a certificate from a CA.
- Certificate must be renewed before expiry.
- HTTP can be redirected to HTTPS.
- HSTS tells browser to use HTTPS for the website for a specified time.
- HSTS helps prevent accidental use of insecure HTTP.

## 4. Same-origin policy and CORS
- Origin contains scheme, domain/host and port.
- Example: `https://site.com:443`
- Same-origin policy restricts how one origin can access data from another origin.
- CORS means Cross-Origin Resource Sharing.
- Server uses CORS response headers to allow selected origins.
- Browser may send an OPTIONS preflight request before certain cross-origin requests.

## 5. Secure cookies and mixed content
- Secure cookie is sent only over HTTPS.
- HttpOnly cookie cannot be read using JavaScript.
- SameSite controls when cookies are sent with cross-site requests.
- Mixed content happens when an HTTPS page loads some resources using HTTP.
- Browsers may block insecure scripts or other active content.

## 6. Lab - inspect HTTPS and browser security
- Open a website and view its certificate from the browser address bar.
- Check certificate owner, issuer and expiry date.
- Use DevTools Console and Network tabs to inspect CORS errors.
- Check if any HTTPS page is loading HTTP resources.
