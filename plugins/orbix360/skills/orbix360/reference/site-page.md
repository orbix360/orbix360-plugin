# One-page site for a tour

Use this when the customer wants a web page (a one-page site) for one of their tours: a property listing, a venue, a hotel, a portfolio, a building project.

## Questions

- Which tour, if they have several (`list_tours`).
- What the page is for and what it should say: the key facts, the contact details to show, anything to leave out. One question at a time; use what they already said.

## Build

- Read the page guide first with `get_page_guide`. It describes the page format, the widgets and their rules; write the page in that format.
- Check `list_site_pages` for a page the tour already has. If there is one, ask whether to update it or make a new one.
- For a new page, choose a template from `list_page_templates` that fits the purpose and make the page with `create_site_page`.
- Pictures must be stored by Orbix360:
  - Views from the tour: `list_tour_pictures`, or a new view of a scene with `add_page_picture_from_scene`.
  - The customer's own pictures, in the chat app: `create_upload_batch` with the target kind `page_pictures` and the page id, one picture first, then the rest, checked with `get_upload_batch_status`.
  - In Claude Code with the pictures on disk: `create_page_picture_upload` for each and send it with `scripts/upload.sh` (see Upload safely in SKILL.md); check with `get_page_picture_status`.
- Read the page with `get_site_page`, then write the whole page with `update_site_page`. If it answers that the draft changed, read it again and redo your change.

## Ask before publishing

Publishing makes the page public. Give the customer the editor link from the page's answer so they can look at the draft, and ask: "Shall I publish it?" Publish with `publish_site_page` only after they say yes in the conversation. If publishing is not allowed on their plan, give them the answer's reason and its link, and leave the page as a draft.

## Hand over

Give the page's public address once it is published, or the editor link while it is a draft, with a short summary of what is on the page.
