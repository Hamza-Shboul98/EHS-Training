
# Bootstrap 5 Training Notes

## Task 1 - Setup & Basics

Bootstrap 5.3.3 was added using CDN links for CSS
and the JavaScript bundle.

### Utility Classes

| Class | Description |
|---|---|
| `bg-light` | Adds a light background color. |
| `bg-white` | Adds a white background color. |
| `p-4` | Adds 1.5rem of padding on all sides. |
| `mb-3` | Adds 1rem of bottom margin. |
| `mb-4` | Adds 1.5rem of bottom margin. |
| `border` | Adds a border around an element. |
| `rounded` | Adds rounded corners. |
| `shadow` | Adds a box shadow. |
| `text-primary` | Applies the primary text color. |
| `text-secondary` | Applies the secondary text color. |
| `text-center` | Centers the text. |
| `fw-bold` | Makes the font bold. |
| `d-flex` | Enables Flexbox layout. |
| `justify-content-center` | Centers items along the main axis. |
| `gap-3` | Adds 1rem of spacing between items. |

### Button Classes

- `btn`: Applies the basic button styling.
- `btn-primary`: Applies the primary button style.
- `btn-outline-secondary`: Applies an outlined secondary button style.

### Conclusion

Bootstrap utility classes help build interfaces quickly
without writing custom CSS for common styling needs.

---

## Task 2 - Grid System

### Responsive Grid

Bootstrap uses a 12-column grid system to create responsive layouts.

| Class | Description |
| --- | --- |
| `row` | Creates a horizontal group of columns. |
| `col-12` | Takes the full row width on small screens. |
| `col-md-6` | Takes half the row width from 768px. |
| `col-lg-4` | Takes one-third of the row width from 992px. |

### Container vs Container-fluid

- `container`: Provides a responsive maximum width based on breakpoints and centers the content.
- `container-fluid`: Takes 100% of the available width at all screen sizes.

### Gutters

Gutters control the spacing between grid columns and rows.

- `g-3`: Adds horizontal and vertical gutters of 1rem.
- `g-2`: Adds horizontal and vertical gutters of 0.5rem.

### Nested Rows

A nested row is a row placed inside an existing column.
It creates a new 12-column grid within the parent column.

### Offset

Offset classes add empty space before a column.
They can be used to position or center columns.

### Order

Order classes change the visual order of columns without
changing their original order in the HTML structure.

- `order-1`
- `order-2`
- `order-3`

### Responsive Testing

| Screen Width | Columns per Row | Result |
| --- | --- | --- |
| 375px | 1 | Passed |
| 768px | 2 | Passed |
| 1024px | 3 | Passed |
| 1440px | 3 | Passed |

### Conclusion

Bootstrap Grid makes responsive layouts easier to build
without writing custom CSS media queries for common layouts.


---

## Task 3 - Components

### Implemented Components

- Responsive Navbar with hamburger menu.
- Six responsive service cards.
- Button variants.
- Badges.
- Alerts.
- Modal.
- FAQ Accordion.
- Footer with navigation links and social media icons.

### Bootstrap Component Classes

| Class | Description |
|---|---|
| `navbar` | Creates a navigation bar. |
| `navbar-expand-lg` | Expands the navbar on large screens. |
| `navbar-toggler` | Creates a mobile navigation toggle. |
| `collapse` | Controls collapsible content. |
| `card` | Creates a content card. |
| `card-img-top` | Displays an image at the top of a card. |
| `card-body` | Contains the main card content. |
| `badge` | Displays small status labels. |
| `alert` | Displays contextual messages. |
| `modal` | Creates a popup dialog. |
| `accordion` | Creates collapsible content sections. |
| `h-100` | Sets the element height to 100%. |

### Bootstrap Icons

Bootstrap Icons 1.11.3 was added using a CDN link.

Social media icons:

- Facebook
- Instagram
- LinkedIn
- GitHub

### Responsive Design

The service cards use the Bootstrap Grid System:

- Mobile: 1 card per row.
- Tablet: 2 cards per row.
- Desktop: 3 cards per row.

### Testing

- Responsive navbar tested successfully.
- Service cards display correctly on desktop and mobile.
- Modal opens and closes correctly.
- Footer navigation works correctly.

### Notes

Social media links and service buttons are placeholders
for demonstration purposes.

### Conclusion

Bootstrap components provide reusable interface elements
that reduce development time and the need for custom CSS
and JavaScript.

---



## Task 4 - Forms & Validation

### Implemented Forms

- Contact Form
- Login Form
- Register Form

### Bootstrap Form Classes

| Class | Description |
|---|---|
| `form-label` | Styles form labels. |
| `form-control` | Styles input and textarea elements. |
| `form-select` | Styles dropdown lists. |
| `form-check` | Provides a wrapper for checkboxes. |
| `form-check-input` | Styles checkbox inputs. |
| `form-check-label` | Styles checkbox labels. |
| `was-validated` | Displays valid and invalid field styles. |
| `invalid-feedback` | Displays custom validation messages. |

### Form Validation

A shared JavaScript file (`validation.js`) is used
to validate all three forms.

- Required field validation.
- Email format validation.
- Minimum password length of 8 characters for registration.
- Password confirmation matching.
- Required terms and conditions agreement.
- Optional Remember Me checkbox.
- Custom Bootstrap validation feedback.

The `checkValidity()` method checks HTML validation rules,
while `setCustomValidity()` handles password matching.

The `preventDefault()` method prevents actual form submission
because the forms are currently frontend prototypes.

### Responsive Design

Bootstrap Grid and Flexbox utilities were used to create
responsive form layouts.

- Mobile: fields are stacked vertically.
- Tablet: selected fields are displayed side by side.
- Desktop: forms are centered with appropriate widths.

### Testing

| Form | 375px | 768px | 1440px |
|---|---|---|---|
| Contact Form | Passed | Passed | Passed |
| Login Form | Passed | Passed | Passed |
| Register Form | Passed | Passed | Passed |

- No horizontal scrolling.
- Validation messages display correctly on mobile.
- Navigation between Login and Register works correctly.
- All functional validation tests passed.

### Notes

The forms use client-side validation only.
Backend integration and server-side validation will be
required when connecting the forms to PHP.


## Task 5 – Rebuild Landing Page with Bootstrap

### Implemented Features

- Responsive navigation bar with hamburger menu.
- Hero section with original brand colors.
- Responsive service cards using Bootstrap Grid.
- About section with a two-column responsive layout.
- Contact section with a LinkedIn link.
- Footer with navigation links.
- Bootstrap Icons.
- Semantic HTML structure.
- Minimal custom CSS (26 lines).

### Pure CSS vs Bootstrap

| Aspect | Pure CSS | Bootstrap |
|---|---|---|
| Layout | Custom Flexbox | Bootstrap Grid and Flex utilities |
| Responsiveness | Manual media queries | Responsive breakpoint classes |
| Spacing | Custom margin and padding | Spacing utility classes |
| Components | Manually styled | Ready-to-use components |
| Development Time | More manual styling | Faster implementation |
| Customization | Full styling control | Utility classes and CSS variables |
| Maintenance | More custom CSS to maintain | Less custom CSS to maintain |

### What I Learned

- How to rebuild an existing website using Bootstrap.
- How to create responsive layouts without custom media queries.
- How to customize Bootstrap buttons using CSS variables.
- How to preserve brand colors with minimal custom CSS.
- When to use Bootstrap utilities instead of writing custom CSS.

### Responsive Testing

| Screen Width | Service Cards per Row | Navbar | Result |
|---|---|---|---|
| 375px | 1 | Collapsed | Passed |
| 768px | 2 | Collapsed | Passed |
| 1024px | 3 | Expanded | Passed |
| 1440px | 3 | Expanded | Passed |

### Functional Testing

- Navigation links: Passed.
- Explore Services button: Passed.
- Hamburger menu: Passed.
- LinkedIn link: Passed.
- Horizontal overflow: None.
- Console errors: None.

### Screenshots

- [Desktop Screenshot](screenshots/landing-page-desktop.png)
- [Mobile Screenshot](screenshots/landing-page-mobile.png)



## Task 6 – Online Store Static Prototype

### Implemented Pages

- `store/products.html` – Product catalog with six responsive cards.
- `store/product-details.html` – Sample product details page.
- `store/cart.html` – Shopping cart with an order summary.
- `store/admin/products.html` – Product management interface.

### Implemented Features

- Responsive navigation bar with hamburger menu.
- Product images, prices, and category badges.
- Search input and category dropdown UI.
- Product details with quantity input.
- Shopping cart with sample quantities and totals.
- Responsive product management table.
- Striped and hoverable table rows.
- Edit and Delete button placeholders.
- Add Product modal with form controls.
- Bootstrap Icons and semantic HTML.

### What I Learned

- How to build a multi-page store interface using Bootstrap.
- How to create responsive tables using `table-responsive`.
- How to use `table-striped` and `table-hover`.
- How to combine Bootstrap forms with modals.
- How to use relative paths between nested pages.
- How to maintain a consistent layout across multiple pages.

### Testing

- Desktop layouts: Passed.
- Mobile layouts (375px): Passed.
- Product images: Passed.
- Navigation between pages: Passed.
- Hamburger menu: Passed.
- Add Product modal: Passed.
- Horizontal page overflow: None.
- Console errors: None.

### Prototype Limitations

This is a static front-end prototype.

- Search and category filtering are UI placeholders.
- Product details display a sample product.
- Cart quantities and totals are static.
- Product creation, editing, and deletion are not connected to a backend.
- Checkout is disabled.
- No database integration is implemented.

### Screenshots

- [Desktop Screenshot](screenshots/store-desktop.png)
- [Mobile Screenshot](screenshots/store-mobile.png)
