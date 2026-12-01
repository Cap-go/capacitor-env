# @capgo/capacitor-env

Read environment values from your Capacitor config at runtime, so one codebase can ship as many white label or multi-tenant apps with different settings.

<a href="https://capgo.app/?ref=plugin_env"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-env" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_env">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_env) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-env` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-env to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_env) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_env)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-env/main/assets/github-social-preview.png" alt="@capgo/capacitor-env for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Runtime config**: `getKey()` returns a value you set in the plugin section of `capacitor.config`.
- **White label friendly**: keep the same web code and change only the native config per app.
- **Native read**: values come from the Capacitor plugin config on iOS and Android.
- **Safe default**: a missing key returns an empty string.
- **Platforms**: iOS and Android. On web, `getKey()` returns an empty string.

## Documentation

The most complete doc is available here: https://capgo.app/docs/plugins/env/

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-env` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-env@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-env` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-env
npx cap sync
```

## API

<docgen-index>

* [`getKey(...)`](#getkey)
* [`getPluginVersion()`](#getpluginversion)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor plugin for accessing environment variables in native code.

This plugin provides a secure way to access environment variables that were
compiled into the native application at build time. Environment variables
can be configured during the build process and accessed at runtime without
exposing them in the web bundle.

### getKey(...)

```typescript
getKey(options: { key: string; }) => Promise<{ value: string; }>
```

Retrieves the value of a specific environment variable by key.

This method fetches environment variables that were set during the native
build process. The variables must be configured in the native project
before they can be accessed at runtime.

| Param         | Type                          | Description                                                    |
| ------------- | ----------------------------- | -------------------------------------------------------------- |
| **`options`** | <code>{ key: string; }</code> | - Configuration object containing the environment variable key |

**Returns:** <code>Promise&lt;{ value: string; }&gt;</code>

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the version of the native Capacitor plugin.

This method returns the current version of the capacitor-env plugin
that is installed in the native application. Useful for debugging
and ensuring compatibility between the web and native components.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

--------------------

</docgen-api>
