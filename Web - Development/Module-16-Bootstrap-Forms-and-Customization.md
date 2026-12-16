# Module 16 - Bootstrap Forms and Customization

## 1. Form controls
- Bootstrap provides styles for inputs, selects and textareas.
- Use `.form-label` for labels.
- Use `.form-control` for common text inputs.
- Input groups place text or buttons beside an input.
- Form checks are used for checkboxes and radio buttons.
- Floating labels show the label inside the input area.

## 2. Form layout and validation feedback
- Bootstrap grid can be used to arrange form fields.
- Validation feedback can show success or error messages.
- Use clear labels and instructions.
- Add suitable error messages near the related field.
- Server should also validate submitted data.

## 3. Tooltips, popovers and toasts
- Tooltip shows a small hint when users interact with an element.
- Popover displays more content than a tooltip.
- Toast shows a short temporary message.
- Some components need JavaScript initialization.
- Check keyboard and screen reader accessibility before using them.

## 4. Theme customization
- CSS variables can change Bootstrap colors and other styles.
- Sass variables can be changed before compiling Bootstrap.
- Color modes can support light and dark themes.
- Use theme values consistently across the page.
- Customization should match the project design.

## 5. Override strategies
- Custom CSS can override Bootstrap styles.
- Prefer reusable classes instead of repeating styles.
- Avoid using `!important` everywhere.
- Use Bootstrap utilities when they already solve the requirement.
- Avoid adding unnecessary CSS and JavaScript.

## 6. Lab - enrollment form
- Create an enrollment form using Bootstrap form controls.
- Add labels, input groups and checkboxes.
- Add validation feedback for invalid fields.
- Apply a custom theme.
- Show a confirmation dialog after successful submission.
