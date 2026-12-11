# Own HTML page

Use this when the customer has written their own web page (an index.html, often with pictures and fonts in a folder) and wants it hosted by Orbix360.

## Questions

- The page's name, which becomes part of its address, unless they already said it. If it is taken, the tool says so: offer the alternative it gives.
- Whether it replaces a page they already have (`list_html_pages`).

## Build

- Read the guide first with `get_html_page_guide`: it says what a page may contain, which outside addresses it may use, and how the contact form, maps and tour frames work.
- If you are writing or changing the HTML yourself, check it with `check_html_page` and fix every problem it lists before uploading.
- Upload the page and its files:
  - In the chat app: `create_upload_batch` with the target kind `html_page_files` and the page name. Ask the customer to drop one picture first, check it with `get_upload_batch_status`, then the whole folder on the same link.
  - In Claude Code with the folder on disk: `create_html_page_file_upload` for each picture or font and send it with `scripts/upload.sh` (see Upload safely in SKILL.md), one first, then the rest.
- Make a preview with `preview_html_page`. If the check refuses the page, explain each problem in plain words and offer to fix it.

## Ask before publishing

Give the customer the preview link and ask: "Shall I publish it?" Publish with `publish_html_page` only after they say yes in the conversation. If publishing needs a plan they do not have, or the page is held for review, tell them what the answer says and give its link.

## Hand over

Give the page's address once it is published (or the preview link), and say how to change it later: ask again, or use the Pages tab in Orbix360.
