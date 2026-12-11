# Tour from photos

Use this when the customer wants a 360° tour from their photos.

## Questions

- The tour's name, unless the request already says it.
- Nothing else up front. Whether it should be public or private, ask only if they mention it; the tour starts as the account's default.

## Build

- Call `get_account`: it says how many tours and photos the plan allows. If the tour would not fit, say so with the answer's link before uploading anything.
- Make the tour with `create_tour`.
- Upload the photos:
  - In the chat app: `create_upload_batch` with the target kind `tour_photos` and the tour id. One photo first, check it with `get_upload_batch_status`, then the rest on the same link.
  - In Claude Code with the photos on disk: `create_photo_upload` for each photo and send it with `scripts/upload.sh` (see Upload safely in SKILL.md), one first, then the rest; check them with `get_photo_status`.
- Wait until every photo is ready. Then look before placing anything: `render_panorama` for each scene, then `render_view` where you need detail.
- Give each scene a clear title with `update_scene` (what the room or place is), and put the scenes in a sensible walking order with `reorder_scenes` if the upload order is not.
- Choose each scene's opening view with `set_scene_heading`, facing the most interesting part of the room or the way in.
- Link the scenes with `add_nav_hotspot`: put each hotspot on the doorway or path that leads to the other scene, as seen in `render_view`, and link both ways. Every scene should be reachable.
- Check the result with `get_tour`.

## Hand over

Call `get_share_links` and give the customer the tour's link, with a short list of the scenes and how they connect. Mention that they can change anything in the Orbix360 editor.
