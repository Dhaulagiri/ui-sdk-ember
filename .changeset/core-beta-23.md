---
"ember-ui-sdk": patch
---

Depend on `@ui-sdk/core` 0.1.0-beta.23, which brings its fixes from beta.14 to beta.23. The Tabs, Segmented Control and Navigation Menu indicators take `@followHover` and get `data-visible` once placed, and the query callbacks of Combobox, Select and Command report `details.composing` while an input method composes.
