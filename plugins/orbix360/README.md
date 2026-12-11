# Orbix360 plugin for Claude Code

Build and change 360° virtual tours on your Orbix360 account without leaving Claude: make a tour from your 360° photos, link its scenes with hotspots, change a tour you already have, record a construction site walk, or make a web page for a tour. Claude uploads your photos and files to your account and gives you the links to share.

The plugin brings two things:

- **The Orbix360 connector** (`https://orbix360.com/mcp`): the MCP server of your Orbix360 account. The first time Claude uses it, you sign in to Orbix360 in your browser and allow the connection. You can disconnect it at any time under Connected apps in your Orbix360 account.
- **The Orbix360 skill**: tells Claude how to run the conversation for each job (a tour, a change to an open tour, a construction walk, a one-page site, your own HTML page), what to ask you, and when to stop and ask before publishing.

## Install

```text
/plugin marketplace add orbix360/orbix360-plugin
/plugin install orbix360@orbix360
```

Then start a new session and ask, for example, "make a 360 tour from the photos in this folder".

In the Claude app, add the Orbix360 connector by its address, `https://orbix360.com/mcp`, and download the skill from https://orbix360.com/developers/mcp instead.

## Promotion in results

Orbix360 has free and paid plans. Some answers from the connector say that an action needs a paid plan (for example publishing an HTML page needs Pro) and link to the Orbix360 plans page. The photo preview shows a small credit line with links to our free 360° viewer website and to Orbix360; in chat apps that show no preview, its answer links each photo to that viewer website. The connector never shows prices or checkout links.

That link to the plans page, in those answers, is the only promotion the plugin carries. There are no affiliate links and no third-party advertising.

## Privacy

What the connector keeps, for how long, and what it never keeps: https://orbix360.com/privacy-policy#ai-connector

## About this repository

Generated from the Orbix360 repository on every production release; changes made here are overwritten. MIT licence.
