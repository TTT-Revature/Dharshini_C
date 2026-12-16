# Module 14 - Bootstrap Grid and Layout

## 1. Container, row and columns
- Bootstrap grid is based on containers, rows and columns.
- Container holds the page content.
- Row groups columns horizontally.
- Columns contain the actual content.
- Bootstrap grid has 12 columns at each breakpoint.
- Use `.row` and `.col` classes to create layouts.

## 2. Responsive columns
- Column classes can change width at different breakpoints.
- Example: `col-12 col-md-6` takes full width on small screens and half width from medium screens.
- `.col` creates equal-width columns automatically.
- `.row-cols-*` controls number of columns in a row.
- Responsive classes help adapt layouts to screen size.

## 3. Gutters and alignment
- Gutters are spaces between columns.
- `g-*` classes control grid gutters.
- Nested grids can be created using another row inside a column.
- Offset classes move columns to the right.
- Order classes change visual column order.
- Alignment utilities align columns and their content.

## 4. Images, tables and display
- `.img-fluid` makes images responsive.
- Responsive tables can use `.table-responsive`.
- Bootstrap table classes provide basic table styling.
- Display utilities control how elements are displayed.
- Use responsive display classes when needed.

## 5. Typography, spacing and Flex utilities
- Bootstrap has heading and text utility classes.
- Spacing classes control margin and padding.
- Flex utilities control direction, alignment and wrapping.
- These utilities help keep page spacing consistent.
- Avoid adding many unnecessary custom styles.

## 6. Lab - responsive course catalog
- Create a navigation area and course catalog.
- Use rows and columns for the card layout.
- Make cards stack on mobile and show multiple columns on larger screens.
- Add responsive images and spacing utilities.
- Test the page at different widths.
