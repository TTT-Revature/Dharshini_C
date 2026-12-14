# Module 11 - CSS Flexbox Layout

## 1. Flex containers and items
- Flexbox is used to arrange items in one dimension.
- Add `display: flex` to create a flex container.
- Direct children become flex items.
- Main axis follows `flex-direction`.
- Cross axis is perpendicular to main axis.
- `row` arranges items horizontally.
- `column` arranges items vertically.

## 2. Alignment and wrapping
- `justify-content` aligns items along the main axis.
- `align-items` aligns items along the cross axis.
- `align-self` changes alignment for one item.
- `flex-wrap: wrap` allows items to move to next line.
- `gap` adds space between flex items.
- These properties help create navigation bars and card layouts.

## 3. Flex sizing
- `flex-grow` controls how extra space is shared.
- `flex-shrink` controls how items shrink when space is less.
- `flex-basis` sets the initial main size of an item.
- `flex` is shorthand for grow, shrink and basis.
- Content and minimum sizes can affect how items shrink.

## 4. Common layout patterns
- Flexbox can create horizontal navigation bars.
- It can align logo and menu items.
- It can create rows of cards.
- Use `justify-content` and `align-items` for alignment.
- Use wrapping and flexible widths for responsive layouts.

## 5. Visual order and accessibility
- `order` changes visual order of flex items.
- It does not change the actual DOM order.
- Keyboard and screen reader order generally follows DOM order.
- Keep visual order and reading order logical.
- Avoid fixed widths that cause overflow on small screens.

## 6. Lab - navigation and card layout
- Create a navigation bar using flexbox.
- Align logo and navigation links.
- Create a row of cards.
- Add wrapping and gap.
- Test the layout on narrow and wide screens.
