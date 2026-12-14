# Module 10 - CSS Typography and Visual Design

## 1. Colors and visual styles
- CSS colors can be written using names, HEX, RGB and HSL.
- Background properties set element background.
- Border adds an outline around an element.
- Box-shadow adds shadow around a box.
- Text should have enough contrast with its background.
- Do not use color alone to communicate important information.

## 2. Fonts and text
- `font-family` sets the typeface.
- Web fonts can be loaded from a font provider or local files.
- `font-size` sets text size.
- `font-weight` controls thickness.
- `line-height` controls space between lines.
- Text hierarchy uses different sizes and weights to show importance.
- Use readable font sizes and line spacing.

## 3. Relative units
- `px` is a fixed CSS length unit.
- `rem` is based on root font size.
- `em` is based on the current element's font size (depending on the property).
- `%` is relative to another value, commonly parent size.
- `vw` and `vh` are based on viewport width and height.
- Intrinsic sizing uses content size, such as `min-content` and `max-content`.

## 4. CSS custom properties
- Custom properties are reusable CSS variables.
- They start with `--`.
- Example: `--primary-color: #14295A;`
- Use them with `var(--primary-color)`.
- They help maintain common colors, spacing and font sizes.
- Variables can be changed in one place and reused across the page.

## 5. Interactive states and motion
- `:hover` applies style when pointer is over an element.
- `:focus` applies when an element receives focus.
- `:focus-visible` helps show keyboard focus.
- `transition` makes property changes smoother.
- `transform` can move, rotate or scale an element.
- `prefers-reduced-motion` lets us reduce animation for users who request it.

## 6. Lab - reusable style guide
- Define common colors and spacing using variables.
- Add heading and paragraph styles.
- Create link and button hover/focus states.
- Check text contrast and readability.
- Test reduced-motion preference.
