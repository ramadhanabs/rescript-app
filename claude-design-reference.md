# Claude Web UI Design Guidelines

A comprehensive design system reference for replicating the Claude web interface aesthetic.

---

## 1. Design Philosophy

### Core Principles
- **Warmth**: Approachable and human-centered, avoiding cold/sterile tech aesthetics
- **Clarity**: Clean layouts with generous whitespace for focused interactions
- **Minimalism**: Reduce visual noise; every element serves a purpose
- **Accessibility**: High contrast, readable typography, and inclusive design

---

## 2. Color Palette

### Primary Colors
| Name | Hex | Usage |
|------|-----|-------|
| Claude Orange | `#DA7756` | Primary accent, brand elements, active states |
| Claude Orange Light | `#E8956F` | Hover states, secondary accents |
| Claude Orange Dark | `#C4684A` | Pressed states |

### Background Colors
| Name | Hex | Usage |
|------|-----|-------|
| Cream | `#FAF9F7` | Primary background |
| Warm White | `#FFFFFF` | Cards, elevated surfaces |
| Light Beige | `#F5F4F0` | Secondary backgrounds, input fields |
| Sand | `#EDEAE3` | Borders, dividers |

### Text Colors
| Name | Hex | Usage |
|------|-----|-------|
| Charcoal | `#1A1A1A` | Primary text, headings |
| Dark Gray | `#3D3D3D` | Body text |
| Medium Gray | `#6B6B6B` | Secondary text, placeholders |
| Light Gray | `#9B9B9B` | Disabled text, hints |

### Semantic Colors
| Name | Hex | Usage |
|------|-----|-------|
| Success | `#2E7D32` | Success states, confirmations |
| Warning | `#ED6C02` | Warnings, caution states |
| Error | `#D32F2F` | Errors, destructive actions |
| Info | `#0288D1` | Informational elements |

### Dark Mode (Optional)
| Name | Hex | Usage |
|------|-----|-------|
| Background Dark | `#1E1E1E` | Primary dark background |
| Surface Dark | `#2D2D2D` | Cards, elevated surfaces |
| Border Dark | `#404040` | Borders, dividers |
| Text Primary Dark | `#F5F5F5` | Primary text |
| Text Secondary Dark | `#A0A0A0` | Secondary text |

---

## 3. Typography

### Font Family
```css
font-family: 'Söhne', -apple-system, BlinkMacSystemFont, 'Segoe UI', 
             'Roboto', 'Oxygen', 'Ubuntu', 'Cantarell', 'Fira Sans', 
             'Droid Sans', 'Helvetica Neue', sans-serif;

/* Monospace for code */
font-family: 'Söhne Mono', 'Monaco', 'Consolas', 'Liberation Mono', 
             'Courier New', monospace;
```

### Type Scale
| Element | Size | Weight | Line Height |
|---------|------|--------|-------------|
| H1 | 32px / 2rem | 600 | 1.25 |
| H2 | 24px / 1.5rem | 600 | 1.3 |
| H3 | 20px / 1.25rem | 600 | 1.4 |
| H4 | 16px / 1rem | 600 | 1.4 |
| Body Large | 18px / 1.125rem | 400 | 1.6 |
| Body | 16px / 1rem | 400 | 1.6 |
| Body Small | 14px / 0.875rem | 400 | 1.5 |
| Caption | 12px / 0.75rem | 400 | 1.4 |

### Font Weights
- **Regular**: 400 — Body text, descriptions
- **Medium**: 500 — Emphasis, labels
- **Semibold**: 600 — Headings, buttons

---

## 4. Spacing System

### Base Unit
Base spacing unit: `4px`

### Spacing Scale
| Token | Value | Usage |
|-------|-------|-------|
| `space-1` | 4px | Tight spacing, inline elements |
| `space-2` | 8px | Related elements, icon gaps |
| `space-3` | 12px | Component internal padding |
| `space-4` | 16px | Standard padding, card padding |
| `space-5` | 20px | Section gaps |
| `space-6` | 24px | Large component padding |
| `space-8` | 32px | Section separation |
| `space-10` | 40px | Major section breaks |
| `space-12` | 48px | Page-level spacing |
| `space-16` | 64px | Large layout gaps |

---

## 5. Border Radius

| Token | Value | Usage |
|-------|-------|-------|
| `radius-sm` | 4px | Small elements, tags |
| `radius-md` | 8px | Buttons, inputs |
| `radius-lg` | 12px | Cards, modals |
| `radius-xl` | 16px | Large cards, containers |
| `radius-2xl` | 24px | Chat bubbles, hero elements |
| `radius-full` | 9999px | Pills, avatars, circular buttons |

---

## 6. Shadows & Elevation

### Elevation Levels
```css
/* Level 1 - Subtle lift */
box-shadow: 0 1px 2px rgba(0, 0, 0, 0.04), 
            0 1px 3px rgba(0, 0, 0, 0.06);

/* Level 2 - Cards, dropdowns */
box-shadow: 0 2px 4px rgba(0, 0, 0, 0.04), 
            0 4px 8px rgba(0, 0, 0, 0.06);

/* Level 3 - Modals, popovers */
box-shadow: 0 4px 8px rgba(0, 0, 0, 0.04), 
            0 8px 16px rgba(0, 0, 0, 0.08);

/* Level 4 - Floating elements */
box-shadow: 0 8px 16px rgba(0, 0, 0, 0.06), 
            0 16px 32px rgba(0, 0, 0, 0.1);
```

---

## 7. Component Specifications

### 7.1 Buttons

#### Primary Button
```css
.btn-primary {
  background: #DA7756;
  color: #FFFFFF;
  padding: 10px 20px;
  border-radius: 8px;
  font-weight: 500;
  font-size: 14px;
  border: none;
  cursor: pointer;
  transition: background 150ms ease;
}
.btn-primary:hover {
  background: #C4684A;
}
.btn-primary:disabled {
  background: #E8D5CF;
  cursor: not-allowed;
}
```

#### Secondary Button
```css
.btn-secondary {
  background: transparent;
  color: #3D3D3D;
  padding: 10px 20px;
  border-radius: 8px;
  font-weight: 500;
  font-size: 14px;
  border: 1px solid #EDEAE3;
  cursor: pointer;
  transition: all 150ms ease;
}
.btn-secondary:hover {
  background: #F5F4F0;
  border-color: #D5D2CB;
}
```

#### Icon Button
```css
.btn-icon {
  width: 36px;
  height: 36px;
  border-radius: 8px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: transparent;
  border: none;
  color: #6B6B6B;
  cursor: pointer;
}
.btn-icon:hover {
  background: #F5F4F0;
  color: #3D3D3D;
}
```

### 7.2 Input Fields

#### Text Input
```css
.input {
  width: 100%;
  padding: 12px 16px;
  font-size: 16px;
  line-height: 1.5;
  color: #1A1A1A;
  background: #FFFFFF;
  border: 1px solid #EDEAE3;
  border-radius: 8px;
  transition: border-color 150ms ease, box-shadow 150ms ease;
}
.input:focus {
  outline: none;
  border-color: #DA7756;
  box-shadow: 0 0 0 3px rgba(218, 119, 86, 0.15);
}
.input::placeholder {
  color: #9B9B9B;
}
```

#### Chat Input (Multiline)
```css
.chat-input {
  width: 100%;
  min-height: 52px;
  max-height: 200px;
  padding: 14px 48px 14px 16px;
  font-size: 16px;
  line-height: 1.5;
  color: #1A1A1A;
  background: #FFFFFF;
  border: 1px solid #EDEAE3;
  border-radius: 24px;
  resize: none;
  overflow-y: auto;
}
.chat-input:focus {
  outline: none;
  border-color: #DA7756;
}
```

### 7.3 Chat Messages

#### User Message
```css
.message-user {
  background: #F5F4F0;
  color: #1A1A1A;
  padding: 12px 16px;
  border-radius: 18px 18px 4px 18px;
  max-width: 85%;
  margin-left: auto;
  font-size: 16px;
  line-height: 1.6;
}
```

#### Assistant Message
```css
.message-assistant {
  background: transparent;
  color: #1A1A1A;
  padding: 0;
  max-width: 100%;
  font-size: 16px;
  line-height: 1.7;
}
```

### 7.4 Cards

```css
.card {
  background: #FFFFFF;
  border: 1px solid #EDEAE3;
  border-radius: 12px;
  padding: 20px;
  box-shadow: 0 1px 2px rgba(0, 0, 0, 0.04);
}
.card:hover {
  border-color: #D5D2CB;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.04), 
              0 4px 8px rgba(0, 0, 0, 0.06);
}
```

### 7.5 Sidebar / Navigation

```css
.sidebar {
  width: 260px;
  background: #FAF9F7;
  border-right: 1px solid #EDEAE3;
  height: 100vh;
  padding: 16px 12px;
}

.nav-item {
  display: flex;
  align-items: center;
  gap: 12px;
  padding: 10px 12px;
  border-radius: 8px;
  color: #3D3D3D;
  font-size: 14px;
  cursor: pointer;
  transition: background 150ms ease;
}
.nav-item:hover {
  background: #F0EDE8;
}
.nav-item.active {
  background: #F0EDE8;
  color: #1A1A1A;
  font-weight: 500;
}
```

### 7.6 Code Blocks

```css
.code-block {
  background: #1E1E1E;
  color: #D4D4D4;
  padding: 16px;
  border-radius: 8px;
  font-family: 'Söhne Mono', monospace;
  font-size: 14px;
  line-height: 1.5;
  overflow-x: auto;
}

.code-inline {
  background: #F5F4F0;
  color: #DA7756;
  padding: 2px 6px;
  border-radius: 4px;
  font-family: 'Söhne Mono', monospace;
  font-size: 0.9em;
}
```

---

## 8. Layout Guidelines

### Chat Container
```css
.chat-container {
  max-width: 768px;
  margin: 0 auto;
  padding: 24px 16px;
}
```

### Page Layout
```css
.page-layout {
  display: flex;
  min-height: 100vh;
}

.main-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  background: #FAF9F7;
}
```

### Responsive Breakpoints
| Breakpoint | Value | Usage |
|------------|-------|-------|
| Mobile | < 640px | Single column, full-width |
| Tablet | 640px - 1024px | Collapsed sidebar |
| Desktop | > 1024px | Full layout with sidebar |

---

## 9. Animation & Transitions

### Timing Functions
```css
--ease-out: cubic-bezier(0.16, 1, 0.3, 1);
--ease-in-out: cubic-bezier(0.65, 0, 0.35, 1);
```

### Standard Durations
| Type | Duration |
|------|----------|
| Micro-interactions | 100-150ms |
| Standard transitions | 200-300ms |
| Page transitions | 300-500ms |

### Common Animations
```css
/* Fade in */
@keyframes fadeIn {
  from { opacity: 0; }
  to { opacity: 1; }
}

/* Slide up */
@keyframes slideUp {
  from { 
    opacity: 0; 
    transform: translateY(8px); 
  }
  to { 
    opacity: 1; 
    transform: translateY(0); 
  }
}

/* Typing indicator pulse */
@keyframes pulse {
  0%, 100% { opacity: 0.4; }
  50% { opacity: 1; }
}
```

---

## 10. Iconography

### Icon Sizes
| Size | Value | Usage |
|------|-------|-------|
| XS | 12px | Inline indicators |
| SM | 16px | Buttons, inputs |
| MD | 20px | Navigation, actions |
| LG | 24px | Feature icons |
| XL | 32px | Empty states |

### Icon Style
- Line weight: 1.5px stroke
- Style: Rounded corners, friendly appearance
- Recommended library: Lucide Icons

---

## 11. Accessibility Guidelines

### Color Contrast
- Normal text: minimum 4.5:1 ratio
- Large text: minimum 3:1 ratio
- Interactive elements: minimum 3:1 ratio

### Focus States
```css
*:focus-visible {
  outline: 2px solid #DA7756;
  outline-offset: 2px;
}
```

### Keyboard Navigation
- All interactive elements must be focusable
- Logical tab order
- Visible focus indicators

---

## 12. Quick Reference - CSS Variables

```css
:root {
  /* Colors */
  --color-primary: #DA7756;
  --color-primary-hover: #C4684A;
  --color-background: #FAF9F7;
  --color-surface: #FFFFFF;
  --color-border: #EDEAE3;
  --color-text-primary: #1A1A1A;
  --color-text-secondary: #6B6B6B;
  --color-text-muted: #9B9B9B;
  
  /* Typography */
  --font-sans: 'Söhne', -apple-system, sans-serif;
  --font-mono: 'Söhne Mono', monospace;
  
  /* Spacing */
  --space-unit: 4px;
  
  /* Radius */
  --radius-sm: 4px;
  --radius-md: 8px;
  --radius-lg: 12px;
  --radius-xl: 16px;
  --radius-full: 9999px;
  
  /* Transitions */
  --transition-fast: 150ms ease;
  --transition-normal: 200ms ease;
}
```

---

## 13. Do's and Don'ts

### ✅ Do
- Use generous whitespace for breathing room
- Maintain warm, approachable color palette
- Keep interactions subtle and smooth
- Prioritize readability and clarity
- Use rounded corners consistently

### ❌ Don't
- Overcrowd interfaces with elements
- Use harsh, cold color schemes
- Add excessive animations or effects
- Sacrifice usability for aesthetics
- Mix different border radius styles inconsistently

---

*Last updated: December 2024*
