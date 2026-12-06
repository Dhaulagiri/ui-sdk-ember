# Installation

Install UI SDK in your Ember app.

Start with an app using Ember 5.12 or newer, with template tag components in `.gts` files.

## Install the Packages

```bash
npm install ember-ui-sdk
```

`ember-ui-sdk` provides the Glimmer components. `@ui-sdk/core` provides their behavior and installs as a dependency.

The v2 addon ships JavaScript and declarations, not raw `.gts` or TypeScript source. Your app's Ember compiler handles its portable templates through the standard template-compilation API. No package-specific source loaders are needed. For template typechecking, use the `@glint/template` version required by your `@glint/ember-tsc`.

The peer range remains Ember 7. Packed-package checks also cover Ember CLI 6.5 discovery, strict contextual declarations with `ember-tsc` 1.5.0, classic production compilation and focused tabs, dialog and combobox interactions. This limited coverage does not establish general Ember 6.5 support.

## Use a Component

Import each component's root from its own entry. The root yields its parts, so a template needs only the one import:

```gts
import { Tabs } from "ember-ui-sdk/tabs"

<template>
  <Tabs @defaultValue="account" as |t|>
    <t.List aria-label="Settings">
      <t.Tab @value="account">Account</t.Tab>
      <t.Tab @value="password">Password</t.Tab>
    </t.List>
    <t.Panel @value="account">Manage your profile.</t.Panel>
    <t.Panel @value="password">Choose a new password.</t.Panel>
  </Tabs>
</template>
```

Options are arguments, like `@defaultValue`, and callbacks are arguments too, like `@onValueChange`. HTML attributes, like `aria-label`, go to the part's element. Each entry also exports every part by name, like `TabsList`, for templates that import them directly.

Each [component page](./README.md) lists the parts a root yields.

## Add Your Styles

Components are unstyled, so you style them with your app's CSS or with Tailwind CSS. Every part sets a `data-slot`, such as `tabs-tab`, and its state as data attributes, such as `data-selected`.

For a default look to start from, import `@ui-sdk/core/web.css` once, at the top of your app's entry, `app/app.ts`:

```ts
import "@ui-sdk/core/web.css"
```

With Tailwind CSS, import it in your global stylesheet instead, after Tailwind. `layer(components)` puts it above Tailwind's base styles, so they don't reset it, and below its utilities, so a class still wins. Import `@ui-sdk/core/layer.css` above both, to declare the `ui-sdk` layer:

```css
@import "@ui-sdk/core/layer.css";
@import "tailwindcss";
@import "@ui-sdk/core/web.css" layer(components);
```

You can render your first component without setting up a provider or adding a portal root.

## Set It Up with an Agent

To have your agent create the app as well, or set up its styles and check the build, copy this prompt instead of the one in the [Introduction](./introduction.md):

```text prompt
Set up ui-sdk in this Ember project with Vite. It needs Ember 5.12 or newer, with template tag (.gts) components.
If the folder is empty, create the project first: npx ember-cli@latest new my-app --directory . --typescript --skip-git

1. Install ember-ui-sdk and @ui-sdk/core with the project's package manager. If a release-age policy blocks the install, stop and ask me instead of changing it.
2. Import the default styles once at the app's entry, app/app.ts: import "@ui-sdk/core/web.css". If the app uses Tailwind CSS, start its global stylesheet with these lines instead, in place of its own @import "tailwindcss", so Tailwind's base styles don't reset them:
   @import "@ui-sdk/core/layer.css";
   @import "tailwindcss";
   @import "@ui-sdk/core/web.css" layer(components);
3. Add a note to AGENTS.md, creating it if needed: before using ui-sdk, follow the ui-sdk skill if it's installed, and read node_modules/ember-ui-sdk/docs/llms.txt. To build a new component, also search node_modules/ember-ui-sdk/docs/core.md by heading, and read rendering.md next to it.
4. If you support skills, run: npx skills@latest add vercel-labs/ui --skill ui-sdk
5. Run the project's build and make sure it passes.

When you're done, ask me what I'd like to build.
```

## Right to Left

Set `dir="rtl"` on the page or a container. Arrow keys and popup placement follow that direction without a provider. Use logical CSS properties, such as `padding-inline-start`, for your styles.
