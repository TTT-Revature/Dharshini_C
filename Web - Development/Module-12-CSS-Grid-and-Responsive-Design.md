# Module 12 - CSS Grid and Responsive Design

## 1. Grid basics
- CSS Grid is used for two-dimensional layouts.
- Add `display: grid` to create a grid container.
- Grid items are the direct children.
- Tracks are rows or columns.
- Grid lines separate tracks.
- `gap` adds space between rows and columns.
- Explicit grid is defined by us; implicit tracks are created automatically when needed.

## 2. Grid sizing
- `fr` represents a share of available space.
- `repeat()` repeats a track pattern.
- `minmax()` sets minimum and maximum track sizes.
- `auto-fit` fits as many tracks as possible and can expand them.
- `auto-fill` keeps space for tracks that could fit.
- These features help create flexible card layouts.

## 3. Grid areas and Flexbox
- `grid-template-areas` names parts of a layout.
- `grid-area` places an item in a named area.
- Items can also be placed using row and column lines.
- Grid is useful for page-level two-dimensional layouts.
- Flexbox is useful for one-dimensional alignment.
- Both can be used together in one page.

## 4. Responsive design
- Responsive design adapts layout to different screen sizes.
- Mobile-first means starting with small-screen styles.
- Media queries apply CSS based on screen or device conditions.
- Breakpoints are widths where layout changes.
- Viewport meta tag helps mobile browsers use device width.

## 5. Fluid layouts and container queries
- `clamp()` sets a minimum, preferred and maximum value.
- It can create fluid font sizes and spacing.
- Container queries apply styles based on a container's size.
- Test pages on mobile, tablet and desktop sizes.
- Avoid horizontal overflow and very small text.

## 6. Lab - responsive dashboard
- Create dashboard sections using CSS Grid.
- Use flexible columns with `fr` and `minmax()`.
- Add media queries for smaller screens.
- Use Flexbox for smaller component alignment.
- Test narrow, medium and wide viewport sizes.
