---
title: Introduction
description: Use unstyled Ember components with keyboard, focus, and screen reader support built in.
---

These docs cover ui-sdk in Ember. Using another framework? See the upstream docs for [React](https://ui-sdk.dev/docs/react), [Vue](https://ui-sdk.dev/docs/vue), [Svelte](https://ui-sdk.dev/docs/svelte), [Solid](https://ui-sdk.dev/docs/solid), [Web Components](https://ui-sdk.dev/docs/web-components) or [Angular](https://ui-sdk.dev/docs/angular). To build your own components from behaviors, see [Core](https://ui-sdk.dev/docs/core).

`ember-ui-sdk` gives you Glimmer components such as Tabs, Popover, and Select, built on ui-sdk's behaviors. They handle interactions, focus, and ARIA attributes. You choose their markup and styles.

Import a component's root, use the parts it yields, and style them with your own CSS.

## Quick Start

Copy this prompt into your agent:

```text prompt
Set up ui-sdk in this Ember project. It needs Ember 5.12 or newer, with template tag (.gts) components.

1. Install ember-ui-sdk and @ui-sdk/core with the project's package manager. If a release-age policy blocks the install, stop and ask me instead of changing it.
2. Add a note to AGENTS.md, creating it if needed: before using ui-sdk, follow the ui-sdk skill if it's installed, and read node_modules/ember-ui-sdk/docs/llms.txt. To build a new component, also search node_modules/ember-ui-sdk/docs/core.md by heading, and read rendering.md next to it.
3. If you support skills, run: npx skills@latest add vercel-labs/ui --skill ui-sdk
```

It installs ui-sdk and points your `AGENTS.md` at the docs that ship with the package. To have your agent create the app and set up its styles too, use the prompt in [Installation](./installation.md#set-it-up-with-an-agent).

## Set It Up

- [Installation](./installation.md): add the package to your Ember app.
- [Components](./components/index.md): browse the components with live examples.
- [Rendering primitives](./rendering.md) and [custom parts](./utilities/custom-parts.md): build your own components from a Core primitive.

## Unofficial

This is a community adapter, not affiliated with Vercel. Core concepts, behaviors and the reference tables live in the [upstream docs](https://ui-sdk.dev/docs).
