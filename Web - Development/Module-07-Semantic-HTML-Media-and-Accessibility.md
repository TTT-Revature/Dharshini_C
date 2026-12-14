# Module 7 - Semantic HTML, Media and Accessibility

## 1. Semantic landmarks
- Semantic HTML elements describe the meaning of content.
- `<header>` is for introductory content.
- `<nav>` contains navigation links.
- `<main>` contains the main page content.
- `<section>` groups related content.
- `<article>` is independent content like a blog post.
- `<aside>` contains related side content.
- `<footer>` contains footer information.
- These elements help browsers, search engines and assistive technologies understand the page.

## 2. Images and alternative text
- `<img>` is used to display an image.
- `src` gives the image path.
- `alt` gives text alternative for the image.
- Alt text should explain the useful information in the image.
- Use empty alt (`alt=""`) for decorative images.
- `<figure>` groups an image or other content.
- `<figcaption>` gives a caption for the figure.

## 3. Responsive images
- Responsive images help show suitable image sizes on different devices.
- `srcset` provides different image options.
- `sizes` tells browser the expected display size.
- `<picture>` allows different image sources or formats.
- Set image width and height to reduce layout shifting.
- `loading="lazy"` delays loading images until they are near the screen.

## 4. Audio, video and iframe
- `<audio>` is used to add audio.
- `<video>` is used to add video.
- `controls` displays browser playback controls.
- Captions help users understand spoken content.
- `<track>` can provide subtitle or caption files.
- `<iframe>` embeds another page or content.
- Use trusted iframe sources and suitable permissions.
- Add a meaningful title to an iframe.

## 5. Accessibility basics
- Accessible name tells assistive technology what a control is.
- Keyboard users should be able to navigate using Tab and other keys.
- Focus order should follow a logical page order.
- Native HTML elements already provide useful keyboard and accessibility behavior.
- Use buttons for actions and links for navigation.
- ARIA can add accessibility information when native HTML is not enough.
- Do not use ARIA to replace correct semantic HTML.

## 6. Lab - accessibility audit
- Check page landmarks and heading order.
- Check all images have suitable alt text.
- Check video/audio alternatives and captions.
- Navigate the page using only keyboard.
- Check visible focus and logical tab order.
