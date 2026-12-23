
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