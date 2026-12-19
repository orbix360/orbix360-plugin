# Construction walk

Use this when the customer has photos from a walk through a building site ("add today's photos to my project", "record this week's walk"). A walk is one visit to the site; each photo is placed at a spot on the project's floor plan.

## Find the project

- Call `list_construction_projects`. With one project, use it without asking. With several, ask which one, naming them.
- Call `get_construction_project` to see whether it has its floor plan. A project has one plan.
- If the account has no project yet, ask the project's name and address and make it with `create_construction_project`, then ask for the plan picture. If a walk needs a plan the project does not have, the tool says so: ask for the plan picture, then set it with `set_project_plan`.
- Do not ask the date or the phase: the walk takes today in the project's own time zone and its current phase unless the customer says otherwise.

## Upload the photos

- Photos on the customer's computer, in any app: `create_upload_batch` with the target kind `walk_import` and the project id. Give the customer the link and say what it accepts (from its answer, including any allowance left on a Free plan). Ask for one photo first, check it with `get_upload_batch_status`, then ask for the rest on the same link, and check until every photo is settled.
- Each accepted photo gives an upload id. Refused photos are named in the answer: tell the customer which and why.

## Record the walk

- Call `import_walk` with the project id and the upload ids, in the order the photos were taken (the capture times in the status answer). Leave out spots at this point: the photos are added to the walk without a place.
- `import_walk` takes a limited number of photos per call. When there are more, send the next group with the walk id its first answer gave, so they join the same walk.

## Place the photos

- Call `get_project_record` for the project: it shows the spots and the earlier walks, with each walk's photos in the order they were taken.
- For each new photo, look at it with `render_view` (with the project id and the photo id) and compare it with the photo at a likely spot from an earlier walk, also with `render_view`. Earlier walks usually follow the same route, so the order of the photos is a strong hint.
- When you are sure where a photo was taken, place it with `place_capture` at that spot. Leave out the facing unless you can tell it: the spot keeps the direction it had.
- When you are not sure, leave the photo unplaced. Never guess a spot.
- Do not create new spots unless the customer tells you where a photo was taken.

## Hand over

Call `get_walk` and tell the customer: the walk is recorded, how many photos are placed, how many are left to place, and the walk page link from its answer, where they can place the rest by tapping the plan.

When the customer wants to share the project, call `get_project_share_link` and give them its link: the project has one permanent link for everyone (homeowner, lender or inspector), opened without an account. If its answer says visitors cannot open it yet, say why. Only the customer sets a password, in the project's Settings on orbix360.com.
