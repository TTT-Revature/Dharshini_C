# Module 9 - CSS Foundations

## 1. Stylesheet linking and CSS syntax
- CSS means Cascading Style Sheets.
- CSS controls the appearance and layout of HTML.
- External CSS is added using `<link rel="stylesheet" href="style.css">`.
- CSS rule contains selector and declaration block.
- Declaration contains property and value.
- Keeping HTML and CSS separate makes code easier to maintain.

## 2. Selectors
- Element selector selects by tag name. Example: `p`.
- Class selector uses dot. Example: `.card`.
- ID selector uses hash. Example: `#header`.
- Combinators select elements based on relationships.
- Attribute selector selects using attributes.
- Pseudo-class selects a state. Example: `:hover`, `:focus`.
- Pseudo-element styles part of an element. Example: `::before`.

## 3. Cascade, inheritance and specificity
- Cascade decides which CSS rule is applied.
- Specificity is used to decide between matching rules.
- ID selectors have higher specificity than class selectors.
- Class selectors have higher specificity than element selectors.
- If specificity is same, later rule usually wins.
- Some properties like color are inherited by child elements.
- Cascade layers help organize groups of CSS rules.

## 4. Box model
- Every element is displayed as a box.
- Content is the actual text or image area.
- Padding is space inside the border.
- Border surrounds padding and content.
- Margin is space outside the border.
- `box-sizing: border-box` includes padding and border in the set width/height.

## 5. Display, flow and positioning
- `display: block` starts on a new line and takes available width by default.
- `display: inline` stays within text flow.
- `inline-block` allows width and height while staying inline.
- Normal flow is the browser's default layout order.
- Position values include static, relative, absolute, fixed and sticky.
- `overflow` controls content that does not fit.
- Stacking context affects how elements appear on top of each other.

## 6. Lab - style the course website
- Link an external CSS file.
- Add styles for headings, paragraphs, links and cards.
- Test selectors and hover/focus states.
- Inspect box model in DevTools.
- Debug styles that are overridden by other rules.
