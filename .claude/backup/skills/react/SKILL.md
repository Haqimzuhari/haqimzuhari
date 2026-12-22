---
name: react
description: React frontend conventions. Use when working in a React project (.jsx/.tsx, react in package.json).
---

Existing project conventions win over these.

- Function components and hooks, TypeScript. Vite for SPAs; Next.js only if the project uses it.
- State: local `useState` first, lift up, context for rare global state. Server state via TanStack Query if installed.
- Derived values are computed during render, not with `useEffect`.
- `useEffect` only to sync with outside systems; clean up subscriptions.
- Stable keys, never array index for dynamic lists.
- No premature `useMemo`/`useCallback`.
- Avoid `dangerouslySetInnerHTML` with user input.
- Semantic HTML, labels on inputs, buttons for actions.
- Commands, only when asked: `npm run dev`, `npm run build`, `vitest`, `eslint`.
