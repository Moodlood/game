# SantientPHP 2D Game Framework — Phase Eight (`v0.5.1`)

## User Interface Framework (`framework/ui/`)

- **`ui_theme.sph`**: Widget kinds (`Panel`, `Button`, `Label`, `TextInput`, `Image`, `ProgressBar`, `Slider`, `Checkbox`, `Dropdown`, `ScrollContainer`, `Tooltip`, `HBox`, `VBox`, `Grid`), 9-point + stretch anchors, alignment, and dark/light `SpUiStyle` themes.
- **`ui_tree.sph`**: Generational `SpUiId` handles, `SpUiNode` tree, `SpUiContext` with DPI/virtual-resolution scaling, and `sp_ui_layout_solve` (anchors, margins, padding, `HBox`/`VBox`/`Grid`, scroll content bounds).
- **`ui_input.sph`**: Z-order hit-testing, bubbling click/change events (`sp_ev_ui_click`, `sp_ev_ui_change`), `Slider` drag, `Checkbox` toggle, `Dropdown` selection, `ScrollContainer` wheel clamping, focus navigation (`sp_ui_focus_next`), and `TextInput` editing.
- **`ui_render.sph`**: Screen-space rendering via `SpRenderBackend` (`screen_space = true`), focus ring, tooltips, and eased tween animations (`sp_ui_start_tween`, `sp_ui_update_tweens`).

