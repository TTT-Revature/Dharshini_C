# Module 8 - HTML Forms and Validation

## 1. Form structure
- `<form>` is used to collect and submit user data.
- `action` tells where form data should be sent.
- `method` tells how data is sent, commonly GET or POST.
- `<label>` gives a name to an input.
- `for` in label should match the input id.
- `name` is used as the field name in submitted data.
- `<fieldset>` groups related fields.
- `<legend>` gives a title to that group.

## 2. Input types and controls
- `<input>` creates form controls.
- Common types: text, email, password, number, date and file.
- `<textarea>` is used for multi-line text.
- `<select>` creates a dropdown list.
- `<option>` is one dropdown choice.
- Radio buttons allow one choice from a group.
- Checkboxes allow selecting multiple options.
- Submit button sends the form.
- Reset button resets form values.

## 3. Required fields and browser validation
- `required` makes a field compulsory.
- `min` and `max` set number or date limits.
- `minlength` and `maxlength` set text length limits.
- `pattern` checks input using a regular expression.
- `autocomplete` helps browser fill known information.
- Browser checks many constraints before form submission.
- Client-side validation improves user experience but can be bypassed.

## 4. Form submission encoding
- GET sends form values in the URL query string.
- URL-encoded form data uses `application/x-www-form-urlencoded`.
- Multipart form data uses `multipart/form-data`.
- Multipart is commonly used for file uploads.
- POST is commonly used when submitting data that changes server state.
- Server should process and validate submitted data.

## 5. Accessible instructions and errors
- Every form field should have a clear label.
- Give instructions when input format is not obvious.
- Error messages should explain what needs to be corrected.
- Connect help or error text to input when needed.
- Client-side validation runs in browser.
- Server-side validation runs on server and is required for security.
- Never trust only browser validation.

## 6. Lab - registration form
- Create a registration form with name, email, password and other fields.
- Add labels and required attributes.
- Add suitable input types and validation.
- Submit the form and inspect request data using DevTools.
- Test both valid and invalid values.
