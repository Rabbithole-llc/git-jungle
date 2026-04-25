# DESIGN.md — Git Jungle Visual System

> Concrete design tokens for the playground. The agent should refer to this for any styling decision rather than inventing values.

---

## Theme: Stylized Neon-Jungle

Imagine *Tron* meets *Princess Mononoke*. Dark, futuristic, organic. Every surface is dark green or near-black; everything important glows. Minimal but feels alive.

**Mood words:** alive, electric, focused, mysterious, achievable.
**Anti-mood words:** corporate, sterile, childish, cluttered, harsh.

---

## Color Palette

```css
/* Base colors */
--jungle-black: #0A0F0A;       /* main background, near-black with green tint */
--jungle-dark: #14201E;        /* secondary background, panels */
--jungle-mid: #1F3A1F;         /* panel borders, dividers */
--jungle-leaf: #2D5A2D;        /* secondary accents, hover states */

/* Neon accents */
--neon-primary: #39FF14;       /* main brand neon green */
--neon-soft: #7FFF7F;          /* softer green, body highlights */
--neon-glow: #39FF1455;        /* primary with 33% alpha for glows */

/* Special events */
--magenta-flash: #FF1493;      /* commits, new branches (rare highlight) */
--gold-tag: #FFD700;           /* save-tags, achievements */

/* Text */
--text-primary: #E8FFE8;       /* off-white with green tint */
--text-muted: #A0B5A0;         /* secondary text, hints */
--text-dim: #5A6F5A;           /* tertiary, timestamps */

/* Status */
--error-red: #FF4136;
--warning-amber: #FFB700;
--success-green: #2ECC40;      /* slightly different from neon — for "good job" not "primary" */
```

**Tailwind extension** (in `tailwind.config.js`):

```js
colors: {
  jungle: {
    black: '#0A0F0A',
    dark: '#14201E',
    mid: '#1F3A1F',
    leaf: '#2D5A2D',
  },
  neon: {
    DEFAULT: '#39FF14',
    soft: '#7FFF7F',
    glow: '#39FF1455',
  },
  magenta: { flash: '#FF1493' },
  gold: { tag: '#FFD700' },
}
```

---

## Typography

**Headings (h1, h2, titles):** `JetBrains Mono`, bold, generous letter-spacing
**Body text:** `Inter`, regular weight
**Terminal:** `JetBrains Mono`, regular weight, no ligatures

Load fonts from Google Fonts in `index.html`:

```html
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&family=JetBrains+Mono:wght@400;700&display=swap" rel="stylesheet">
```

**Font scale:**
- Hero (intro title): 4rem / 72px
- H1: 2.5rem / 40px
- H2: 1.75rem / 28px
- Body: 1rem / 16px
- Small: 0.875rem / 14px
- Terminal: 0.95rem / 15px

---

## Spacing & Layout

- Base unit: `0.5rem` (8px)
- Panel padding: `1.5rem` (24px)
- Panel border-radius: `0.75rem` (12px)
- Panel border: `1px solid var(--jungle-mid)`
- Default gap between panels: `1rem` (16px)

**Main game viewport:** Max-width `1400px`, centered, with `2rem` outer padding.

---

## Glow & Shadow

Neon elements get a subtle glow via box-shadow:

```css
.glow-soft {
  box-shadow:
    0 0 8px var(--neon-glow),
    0 0 24px var(--neon-glow);
}

.glow-strong {
  box-shadow:
    0 0 12px var(--neon-primary),
    0 0 32px var(--neon-glow),
    0 0 64px var(--neon-glow);
}

.glow-text {
  text-shadow: 0 0 8px currentColor;
}
```

Use sparingly — glow is for IMPORTANT things (active commits, the title, win states), not every element.

---

## Animation Defaults

- Default duration: `600ms`
- Default easing: `cubic-bezier(0.16, 1, 0.3, 1)` (smooth ease-out)
- Hover state transition: `200ms`
- Page transition: `400ms`
- "Reduce motion" preference respected — when on, all animations become 1ms

---

## Component Reference

### NeonButton

```jsx
<button className="
  px-6 py-3
  bg-jungle-dark
  border border-neon
  text-neon
  font-mono font-bold
  uppercase tracking-wider
  rounded-lg
  glow-soft
  hover:bg-neon hover:text-jungle-black hover:glow-strong
  transition-all duration-200
">
  ▸ Enter the Jungle
</button>
```

### Terminal block

- Background: `--jungle-black`
- Border: `1px solid --jungle-mid`
- Padding: `1rem`
- Font: `JetBrains Mono`, `0.95rem`
- Cursor: blinking neon green block, 8px wide, 1.2em tall
- Prompt prefix: `$ ` in `--neon-soft`
- User input: `--neon-primary`
- Output: `--text-primary`
- Errors: `--error-red`

### Commit node (in GitGraph)

- Default: 12px diameter circle, `--neon-primary` fill, `glow-soft` shadow
- Active (HEAD): 16px diameter, `glow-strong`, slow pulse animation (1.5s loop)
- New (just created): briefly scales 1 → 1.4 → 1, magenta flash
- Connected by 2px lines in `--neon-soft`

### Branch label

- Small pill near the latest commit on each branch
- Background: `--jungle-mid`
- Border: `1px solid --neon-soft`
- Text: `--neon-soft`, JetBrains Mono, 12px
- Padding: `2px 8px`
- `main` branch label is special — gold border (`--gold-tag`) to indicate it's the canonical branch

---

## Decorative Elements

Subtle, always-present, never distracting:

1. **Vine accents** at the four screen edges — thin SVG curves in `--jungle-mid`, ~5% opacity. Static, no animation.
2. **Drifting fireflies** — 5-10 tiny `--neon-soft` dots floating slowly upward across the screen. CSS animation, very subtle. ~3% screen real estate. Disabled in reduce-motion mode.
3. **Background gradient** — radial gradient from `--jungle-dark` at center to `--jungle-black` at edges. Very subtle, gives depth.

---

## Iconography

Use **Lucide React** (`lucide-react`) for any icons. Match the style:

- Stroke width: 1.5
- Color: contextual (usually `--neon-primary` or `--text-primary`)
- Size: 16px in compact UIs, 24px in panels, 48px in hero spots

---

## Responsive Breakpoints

- Mobile: `< 768px` — single column, terminal full-width below graph
- Tablet: `768px - 1024px` — same as desktop but narrower
- Desktop: `> 1024px` — full 3-panel layout

The product is desktop-first. Mobile is "doesn't break" not "polished."

---

## Accessibility

- All text must meet WCAG AA contrast (the neon-on-dark already does, but verify)
- All interactive elements keyboard-accessible
- Focus states visible (use `--neon-primary` 2px outline)
- `prefers-reduced-motion` respected for all animations
- Terminal accepts keyboard input naturally, no mouse needed

---

## Inspiration References (for the agent)

If the agent needs visual inspiration for elements not specified here:

- **Linear app** (linear.app) — clean dark UI, subtle animations, focused
- **Vercel.com** — minimal, polished, dark with accent colors
- **Tailscale's marketing** — terminal aesthetic done right
- **Synthwave UIs** — neon glows on dark
- **Game UI: Hades** — for reference on subtle glow + readable type

DO NOT make it look like:
- Generic SaaS dashboards
- Children's educational software
- Enterprise developer tools (too sterile)
- Cyberpunk 2077 (too aggressive)

---

*Stay neon. Stay leafy.* 🌿
