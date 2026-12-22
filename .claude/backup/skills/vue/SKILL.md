---
name: vue
description: Vue 3 frontend conventions. Use when working in a Vue project (.vue files, vue in package.json).
---

Existing project conventions win over these.

- Vue 3, Composition API, `<script setup>`. TypeScript if the project uses it.
- Vite, vue-router, Pinia only for state shared across pages.
- Props down, events up. Typed `defineProps`/`defineEmits`; `defineModel` for v-model.
- `computed` over `watch`; `watch` only for side effects.
- Composables `useX` in `composables/`. PascalCase component files.
- `:key` on every `v-for`; never `v-if` and `v-for` on the same element.
- No `v-html` with user input.
- Native first: CSS over JS, native form elements, semantic HTML with labels.
- Commands, only when asked: `npm run dev`, `npm run build`, `vitest`, `eslint`.
