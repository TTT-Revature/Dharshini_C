# Module 6 - HTML Foundations

## 1. HTML document structure
- `<!DOCTYPE html>` tells browser to use modern HTML mode.
- `<html>` is the root element of the page.
- `<head>` contains page information and metadata.
- `<body>` contains the visible page content.
- `lang` tells the main language of the page.
- Metadata gives extra information about the document.
- UTF-8 supports different languages and characters.
- Viewport meta tag helps page display properly on mobile.

## 2. Elements, attributes, nesting, comments and character references
- Element usually has opening tag, content and closing tag.
- Example: `<p>Hello</p>`.
- Attributes give extra information to an element.
- Example: `<a href="home.html">Home</a>`.
- Some elements are void elements and do not have closing tags. Example: `img`, `br`, `input`.
- Nesting means placing one element inside another element.
- Elements should be closed in correct order.
- HTML comments are written as `<!-- comment -->`.
- Character references are used for special characters.
- Examples: `&lt;` for <, `&gt;` for >, `&amp;` for &.

## 3. Headings, paragraphs, emphasis and quotations
- Headings are written using `h1` to `h6`.
- `h1` is the main heading and `h6` is the smallest level.
- `<p>` is used for paragraph text.
- `<strong>` shows important text.
- `<em>` gives emphasis to text.
- `<blockquote>` is used for a longer quotation.
- `<q>` is used for a short inline quotation.
- Heading order should describe the page structure clearly.

## 4. Links and paths
- `<a>` tag is used to create links.
- `href` contains the destination.
- Absolute URL contains the full address.
- Relative path points to a file based on current file location.
- `../` is used to move to the parent folder.
- Fragment identifier uses `#` to go to a section with matching id.
- Navigation links help users move between pages.

## 5. Lists and tables
- `<ul>` creates an unordered list with bullets.
- `<ol>` creates an ordered list with numbers.
- `<li>` is used for each list item.
- `<dl>` creates a description list.
- `<dt>` is the term and `<dd>` is its description.
- Tables are used for tabular data.
- `<table>` creates table, `<tr>` creates row, `<th>` creates heading cell and `<td>` creates data cell.
- Use `<caption>` to describe the table.
- Use proper row and column headings for accessibility.

## 6. Lab - multi-page course website
- Create pages like home, courses and contact.
- Add navigation links between pages.
- Use headings, paragraphs, lists and tables.
- Add links to specific sections using id and `#`.
- Validate the HTML and check all links in browser.
