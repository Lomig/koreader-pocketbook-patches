# KOReader PocketBook patches

Userpatches for KOReader on PocketBook, used on an Era (FW6) and an Era Lite
(FW7) with KOReader 2026.07. Wi-Fi related patches live in their own repo:
[koreader-pocketbook-wifi](https://github.com/Lomig/koreader-pocketbook-wifi).

- `2-eralite-button-rotation-map.lua` — Era Lite (PB710) only: swap the page
  buttons when the device is rotated. Unlike the original Era, the Era Lite's
  firmware does not translate the buttons on rotation, but upstream's device
  definition copies the Era's `inkview_translates_buttons = true`, which
  disables KOReader's own rotation map — so the buttons never swap on a 180°
  flip. This restores KOReader's standard rotation map. Should become
  unnecessary (and must then be removed to avoid a double swap) once the
  device definition is fixed upstream.
- `2-bookloadcover-plus.lua` — display the book cover while opening and
  closing documents.
- `2-finished-books-look.lua` — distinct look for finished books in the cover
  browser (configurable fading, "done" corner mark). Needs the icons from
  `assets/`.
- `2-progress-badge.lua` — reading-progress badge on covers in the cover
  browser (configurable size/position). Needs the icons from `assets/`.
- `2-infomessage-corner.lua` — show InfoMessage popups in the bottom-right
  corner instead of the screen center. Interactive dialogs stay centered.
- `2-skip-first-repaint.lua` — keep the previous screen visible during the
  first book load after boot instead of flashing to a cleared screen.

## Install

Copy the `.lua` files to `applications/koreader/patches/` on the device
(create the folder if needed) and the files from `assets/resources-icons/`
to `applications/koreader/resources/icons/`, then restart KOReader.
Enable/disable patches under Tools → Patch management. Log output ends up in
`applications/koreader/crash.log`.
