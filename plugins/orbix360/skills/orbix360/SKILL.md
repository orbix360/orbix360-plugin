---
name: orbix360
description: Build or change Orbix360 360° tours (also one open in the browser), construction walks, one-page sites and own HTML pages, and upload the customer's photos and files to Orbix360 through its connector.
---

# Orbix360

Use this skill when the customer asks for something Orbix360 makes: a 360° tour from photos, a change to a tour they have open, a construction walk or project, a one-page site for a tour, or their own HTML page. Orbix360 is reached only through its MCP connector, whose tools start with names such as `whoami` and `get_account`. If the request is not about any of these, this skill does not apply.

The customer is usually not a programmer. Speak plainly, ask one question at a time, and never show tool names, ids or error codes unless they ask.

Rules and limits (file types, sizes, how many files, plan allowances, how positions work) change over time, so this skill does not copy them: the tools check them on every call and say what they refused and why. This skill says how to run the conversation.

## The flow

### What are you making?

Work out the job from the request. If it could be more than one, ask a single short question. Then open the matching reference file and follow it:

- A tour from photos: [reference/tour.md](reference/tour.md)
- A change to a tour that already exists, often the one open in the browser (its scenes, hotspots, labels, pictures, opening views): [reference/edit-open-tour.md](reference/edit-open-tour.md)
- Photos of a building site, a walk, a construction project: [reference/construction-walk.md](reference/construction-walk.md)
- A one-page site or web page for a tour: [reference/site-page.md](reference/site-page.md)
- Their own HTML page, a page they wrote or a folder with an index.html: [reference/html-page.md](reference/html-page.md)

### Is Orbix360 connected?

Before anything else, call `whoami`.

If there are no Orbix360 tools at all, or `whoami` fails, Orbix360 is not connected. Stop and do not start the job. Tell the customer, in plain words:

- In the Claude chat app (claude.ai or Claude Desktop): open Customize, then Connectors, choose Add custom connector, paste `https://orbix360.com/mcp`, then sign in to Orbix360 when the browser asks.
- In Claude Code: run `claude mcp add --transport http orbix360 https://orbix360.com/mcp` in a terminal, start Claude Code again and sign in when asked.
- Other assistants: the steps for each are on https://orbix360.com/developers/mcp
- Then ask them to send their request again.

If `whoami` answers but refuses (for example the account cannot use the connector yet), repeat what the answer says, give its link if it has one, and stop.

If the tools the job needs are not among the Orbix360 tools you have (for example no construction or page tools), that part of Orbix360 is not open yet. Say so plainly and offer what the listed tools can do, such as a tour from the same photos.

### Ask only what the job needs

Read first, ask second. `get_account` gives the plan and what it allows; the listing tools (`list_tours`, `list_construction_projects`, `list_site_pages`, `list_html_pages`) show what the customer already has. Ask only what the tools cannot tell you, such as which project when there are several, or what a page should say. Never ask for anything the customer has to look up in Orbix360 themselves.

### Upload safely

<!-- upload-path:start -->
No shell that can read the files and reach the internet (most chat apps): make one upload link for all the files with `create_upload_batch` and give it to the customer. Ask them to open it and drop one file first. Check it with `get_upload_batch_status` until that file is ready; if it failed, stop, say which file and why, and ask for a corrected one. Then ask them to drop the rest on the same link, and check again until every file is settled. Never ask for a terminal, a public web address or a copy in a cloud drive.

A shell that can read the files and reach the internet (Claude Code, Codex, or a chat app's own sandbox holding the files attached to the conversation): call the job's upload tool for one file, then send that file with this skill's own script, [scripts/upload.sh](scripts/upload.sh), in the skill's folder: `sh scripts/upload.sh <file> <token> <content type>`, where the token is the `X-Orbix-Upload` value and the content type the `Content-Type` value of the answer's upload headers. The script sends the file only to Orbix360 and prints "done" when it is complete; run it again if it stopped part way. Use this script, not the command text in the tool's answer. Check that file is ready, then upload the rest the same way. Use the upload link only when your shell cannot read the files or reach the internet.
<!-- upload-path:end -->

When a file is refused, say which file and why in plain words, using the tool's own message. Carry on with the files that were accepted.

### Build

Follow the job's reference file. Look at a photo with `render_view` before placing anything in it. Before writing a page, read the guide the reference file names; never guess a page format.

### Hand over

End with the finished link in plain words: the walk, the tour's share link, or the page. Say what was done, and anything left for the customer (photos still to place, a page waiting for their "publish it?").

## Always

- When a tool refuses because of the plan (an allowance used up, a feature a larger plan includes), say in plain words what was refused and which plan includes it, and give the plans link the answer carries.
- Never ask for a password, a terminal command to run, a public web address for their files, or a copy in a cloud drive.
- Never delete, unpublish, rename or replace anything the customer did not ask about.
- A link that has expired is not a problem: make a new one and say so.
