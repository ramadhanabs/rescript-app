# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a ReScript + Vite + React application with Tailwind CSS 4. The app follows Claude's UI design aesthetic (warm colors, generous whitespace, rounded corners) as documented in `claude-design-reference.md`.

## Development Workflow

### Running the App

**Development requires TWO terminals running concurrently:**

Terminal 1 - ReScript compiler in watch mode:
```sh
npm run res:dev
```

Terminal 2 - Vite dev server:
```sh
npm run dev
```

The ReScript compiler must run first or alongside Vite. ReScript compiles `.res` files to `.res.mjs` files, which Vite then serves.

### Other Commands

```sh
npm run res:build     # Compile ReScript once
npm run res:clean     # Clean ReScript build artifacts
npm run build         # Production build (runs Vite build)
npm run preview       # Preview production build
```

## Architecture

### Build System

- **ReScript Compiler**: Compiles `.res` source files to ES6 modules (`.res.mjs` files) with `in-source: true`
- **Vite**: Bundles the compiled JavaScript with Fast Refresh for React components
- **JSX Version**: Using JSX v4 (ReScript's latest)

### File Structure

```
src/
├── Main.res              # Entry point - renders App into #root
├── App.res               # Root component - router logic
├── pages/
│   ├── Home.res          # Home page (list{})
│   ├── Detail.res        # Detail page (list{"detail", id})
│   └── NotFound.res      # 404 page (catch-all)
└── bindings/
    └── DateFns.res       # External JS bindings for date-fns
```

### Routing

Uses `RescriptReactRouter` (built-in) with pattern matching:
- Root path `/` → `<Home />`
- `/detail/:id` → `<Detail id />`
- All other paths → `<NotFound />`

Router logic lives in `src/App.res` using `url.path` list pattern matching.

### ReScript-JavaScript Interop

- **External bindings**: Use `@module` and `external` for JS libraries (see `src/bindings/DateFns.res`)
- **Raw JavaScript**: Use `%%raw()` for importing CSS or running JS directly (see `src/Main.res:1`)
- **Dependencies**: Declared in both `package.json` and `rescript.json`

### Compiled Output

`.res.mjs` files are **tracked in git** intentionally. This allows:
1. Reviewing actual JS output in PRs
2. Sanity checking compiler behavior during upgrades
3. Non-ReScript developers to understand changes

To opt-out: Delete all `src/**/*.res.mjs` files and add `src/**/*.res.mjs` to `.gitignore`.

## Fast Refresh Requirement

Vite's Fast Refresh **requires interface files** (`.resi`) for each React component:
- Create `Component.resi` for each `Component.res` that exports React components
- Only export React components from component files
- Exporting non-component values disables Fast Refresh (watch browser console for warnings)

Example: `src/App.resi` exists to enable Fast Refresh for `src/App.res`.

## Styling

- **Tailwind CSS 4** integrated via Vite plugin
- Design system documented in `claude-design-reference.md` with specific colors, spacing, typography
- Primary brand color: `#DA7756` (Claude Orange)
- Background: `#FAF9F7` (Cream)

## Important Notes

- ReScript uses `.res` extension, compiles to `.res.mjs`
- ReScript syntax uses pattern matching, pipe operator `->`, and labeled arguments with `~`
- Vite config ignores ReScript build artifacts (`lib/bs/**`, `lib/ocaml/**`) to prevent unnecessary HMR triggers
- Entry point in `index.html` references compiled output: `/src/Main.res.mjs`
