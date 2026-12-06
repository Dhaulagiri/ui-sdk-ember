---
"ember-ui-sdk": patch
---

Drop the `@glimmer/tracking` peer dependency. Apps that don't list it themselves, like a new Ember 7 app, had pnpm install the standalone npm package for this addon, whose tracking Ember never reads, so parts that render from state, like a checkbox's indicator or a date picker's content, never appeared. The addon now uses the `@glimmer/tracking` that `ember-source` provides.
