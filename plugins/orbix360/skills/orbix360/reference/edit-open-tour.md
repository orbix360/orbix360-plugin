# Change a tour that is already open

Use this when the customer is looking at one of their tours, usually in the browser with the assistant beside it, and asks to explain or change it: scenes, hotspots, info labels, pictures, opening views.

## Work out what they are looking at

- The tour: read it from the page address. A viewer address holds the owner's id, then the tour's id, then the tour's name. Confirm with `get_tour`; use `list_tours` to find it by name when there is no address to read.
- If `get_tour` does not find the tour, it belongs to another Orbix360 account or another Orbix360 site than the one connected. Say so and stop. Never make the change on a different tour instead.
- The scene: if the address names a scene, use it. Otherwise, if the customer has not moved since the page loaded, it is the tour's first scene. If they have moved, read the page (the scene's title or the labels of the hotspots in view) and match it to the scenes `get_tour` lists, or ask "Which room are you in?". Do not guess silently.
- "This", "here", "on the right" mean what is on screen. Use `render_view` in the direction the customer is facing to turn their words into a place in the photo.

## Questions

- Only what the page and the tools cannot tell you: which scene, when it is unclear, and which item, when several match.
- For several changes at once ("redo all the labels"), list what you will change first, then do it.

## Change it with the tools, not the page

- Never click through the Orbix360 editor to make a change. Use the tools: `add_info_hotspot`, `update_info_hotspot`, `add_nav_hotspot`, `remove_hotspot`, `add_flat_image`, `update_flat_image`, `remove_flat_image`, `set_scene_heading`, `update_scene`, `reorder_scenes`.
- Read the page only to see which tour and scene are on screen. Clicking around is slower and uses far more of the customer's allowance than one tool call.
- Call `get_tour` before changing anything, for the current ids and looks.
- Before placing anything, look with `render_view` and read the position off its gridlines.
- Match the tour's style: a new hotspot copies the icon, colour and size of the tour's existing hotspots of the same kind, as `get_tour` reports them, unless the customer asks otherwise.

## After every change

- Check the placement with `render_view` centred on the new or moved item.
- `render_view` draws every hotspot as the same outline marker, so it cannot confirm a colour or icon change. Say so and ask the customer to look.
- Tell the customer in a sentence or two what changed, give the scene link the tool answered, and ask them to reload the tab to see it.
- Once in the conversation, warn: if this tour is also open in the Orbix360 editor, reload it there before saving, or saving will undo these changes.

## Ask first

- `delete_scene` and `delete_tour` cannot be undone. Confirm the exact scene or tour with the customer before calling either.
- Changes are live for the tour's visitors at once. If the customer says they are only trying things out, suggest a copy or a test tour.
