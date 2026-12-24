extends Control
## The whole screen UI for the slice: points, the chore card, the palette
## drawer, the thumb stick and zoom buttons. Built in code so there is no
## theme file to keep in sync.
##
## Every element is anchored to a screen edge, so the same UI fits a phone in
## landscape and a tablet in landscape.

signal prop_picked(id: String)
signal mow_pressed
signal windows_pressed
signal mop_pressed
signal zoom_pressed(step: float)
signal delete_pressed
signal turn_pressed
signal home_pressed
signal build_pressed
signal build_done_pressed
signal build_tool_pressed(tool: String)
signal build_kind_pressed(kind: String)

var joystick: Control
var _points_label: Label
var _coin: ColorRect
var _chore_mow: Button
var _chore_win: Button
var _chore_mop: Button
var _hint_bg: Panel
var _progress_bg: ColorRect
var _progress_fill: ColorRect
var _hint: Label
var _popup: Label
var _palette: HBoxContainer
var _progress_width := 586.0
var _scroll: ScrollContainer
var _cards := {}
var _chosen := ""
var _drag_id := ""
var _drag_dx := 0.0
var _drag_from := 0
var _delete_button: Button
var _turn_button: Button
var _home_button: Button
var _build_button: Button
var _build_bar: HBoxContainer
var _zoom_in: Button
var _zoom_out: Button
var _build_tools := {}
var _build_kinds := {}
var build_mode_on := false

const INK := Color(0.16, 0.13, 0.1)
const CARD := Color(1.0, 0.97, 0.88, 0.95)
const GOOD := Color(0.35, 0.72, 0.33)
const AMBER := Color(0.95, 0.72, 0.25)
const EDGE := 18.0

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _style(bg: Color, radius: int = 22) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = bg
	s.set_corner_radius_all(radius)
	s.content_margin_left = 14.0
	s.content_margin_right = 14.0
	s.content_margin_top = 8.0
	s.content_margin_bottom = 8.0
	s.shadow_color = Color(0, 0, 0, 0.18)
	s.shadow_size = 4
	return s

func _label(text: String, font_size: int, color: Color = INK) -> Label:
	var l := Label.new()
	l.text = text
	l.add_theme_font_size_override("font_size", font_size)
	l.add_theme_color_override("font_color", color)
	l.add_theme_color_override("font_outline_color", Color(1, 1, 1, 0.9))
	l.add_theme_constant_override("outline_size", 6)
	return l

func _button(text: String, font_size: int, bg: Color) -> Button:
	var b := Button.new()
	b.text = text
	b.add_theme_font_size_override("font_size", font_size)
	b.add_theme_color_override("font_color", INK)
	b.add_theme_stylebox_override("normal", _style(bg))
	b.add_theme_stylebox_override("hover", _style(bg.lightened(0.1)))
	b.add_theme_stylebox_override("pressed", _style(bg.darkened(0.12)))
	b.add_theme_stylebox_override("disabled", _style(bg.lerp(CARD, 0.5)))
	b.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	b.focus_mode = Control.FOCUS_NONE
	return b

## Pin a control to an edge. x0,y0 is the top left corner and x1,y1 the bottom
## right corner, each measured from its own edge of the screen.
func _pin(c: Control, ax: float, ay: float, x0: float, y0: float, x1: float, y1: float) -> void:
	c.anchor_left = ax
	c.anchor_right = ax
	c.anchor_top = ay
	c.anchor_bottom = ay
	c.offset_left = x0
	c.offset_top = y0
	c.offset_right = x1
	c.offset_bottom = y1

func build(catalogue: Array) -> void:
	# Points, top left. One solid card, so nothing behind it can hide it.
	var badge := Panel.new()
	badge.add_theme_stylebox_override("panel", _style(CARD, 26))
	badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_pin(badge, 0.0, 0.0, 24.0, 16.0, 284.0, 100.0)
	add_child(badge)

	_coin = ColorRect.new()
	_coin.color = Color(0.96, 0.78, 0.25)
	_coin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_coin.position = Vector2(16, 18)
	_coin.size = Vector2(48, 48)
	badge.add_child(_coin)

	_points_label = _label("0", 44)
	_points_label.add_theme_constant_override("outline_size", 0)
	_points_label.position = Vector2(76, 4)
	_points_label.size = Vector2(190, 76)
	_points_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	badge.add_child(_points_label)

	# Chore cards, top row: mow, windows, mop. Pinned from the left so the
	# row fits between the points card and the Turn button.
	_chore_mow = _button("Mow the lawn", 22, AMBER)
	_chore_mow.pressed.connect(func() -> void: mow_pressed.emit())
	_pin(_chore_mow, 0.0, 0.0, 294.0, 16.0, 484.0, 92.0)
	add_child(_chore_mow)

	_chore_win = _button("Windows", 22, AMBER)
	_chore_win.pressed.connect(func() -> void: windows_pressed.emit())
	_pin(_chore_win, 0.0, 0.0, 492.0, 16.0, 682.0, 92.0)
	add_child(_chore_win)

	_chore_mop = _button("Mop the floor", 22, AMBER)
	_chore_mop.pressed.connect(func() -> void: mop_pressed.emit())
	_pin(_chore_mop, 0.0, 0.0, 690.0, 16.0, 880.0, 92.0)
	add_child(_chore_mop)

	_progress_bg = ColorRect.new()
	_progress_bg.color = Color(1, 1, 1, 0.35)
	_progress_bg.visible = false
	_progress_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_pin(_progress_bg, 0.0, 0.0, 294.0, 98.0, 880.0, 118.0)
	add_child(_progress_bg)

	_progress_fill = ColorRect.new()
	_progress_fill.color = GOOD
	_progress_fill.position = Vector2.ZERO
	_progress_fill.size = Vector2(0, 20)
	_progress_fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_progress_bg.add_child(_progress_fill)

	# Hint line, just under the cards, on its own solid card so it reads on
	# the sky, the grass and the sand alike.
	_hint_bg = Panel.new()
	_hint_bg.add_theme_stylebox_override("panel", _style(CARD, 20))
	_hint_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_hint_bg.visible = false
	_pin(_hint_bg, 0.5, 0.0, -285.0, 122.0, 285.0, 170.0)
	add_child(_hint_bg)

	_hint = _label("", 26)
	_hint.add_theme_constant_override("outline_size", 0)
	_hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_hint.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_pin(_hint, 0.5, 0.0, -285.0, 122.0, 285.0, 170.0)
	add_child(_hint)

	# Popup, centre of the screen ("+10").
	_popup = _label("", 72, Color(0.25, 0.62, 0.22))
	_popup.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_popup.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_popup.modulate.a = 0.0
	_pin(_popup, 0.5, 0.4, -90.0, -45.0, 90.0, 45.0)
	add_child(_popup)

	# Remove button, top right. One tap turns remove mode on, a second tap
	# turns it off again.
	_delete_button = _button("Remove", 30, CARD)
	_delete_button.pressed.connect(func() -> void: delete_pressed.emit())
	_pin(_delete_button, 1.0, 0.0, -204.0, 16.0, -24.0, 100.0)
	add_child(_delete_button)

	# Turn button, left of Remove. Shows only while a prop card is chosen.
	_turn_button = _button("Turn", 30, CARD)
	_turn_button.pressed.connect(func() -> void: turn_pressed.emit())
	_pin(_turn_button, 1.0, 0.0, -392.0, 16.0, -212.0, 100.0)
	_turn_button.visible = false
	add_child(_turn_button)

	# Home button: opens the home picker. Under Remove, out of the way.
	_home_button = _button("Home", 22, CARD)
	_home_button.pressed.connect(func() -> void: home_pressed.emit())
	_pin(_home_button, 1.0, 0.0, -204.0, 112.0, -24.0, 164.0)
	add_child(_home_button)

	# Build button: the adult changes the floor and the walls. Under Home.
	_build_button = _button("Build", 22, CARD)
	_build_button.pressed.connect(func() -> void: build_pressed.emit())
	_pin(_build_button, 1.0, 0.0, -204.0, 176.0, -24.0, 228.0)
	add_child(_build_button)

	_build_bar = _build_bar_row()

	# Thumb stick, bottom left.
	joystick = preload("res://scripts/joystick.gd").new()
	_pin(joystick, 0.0, 1.0, EDGE, -258.0, 258.0, -18.0)
	add_child(joystick)

	# Palette drawer, bottom, to the right of the stick.
	var scroll := ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_pin(scroll, 0.0, 1.0, 280.0, -168.0, 0.0, -12.0)
	scroll.anchor_right = 1.0
	scroll.offset_right = -110.0
	add_child(scroll)
	_scroll = scroll
	# The bar is only a hint. A finger drags the row itself.
	scroll.get_h_scroll_bar().custom_minimum_size = Vector2(0, 16)

	_palette = HBoxContainer.new()
	_palette.add_theme_constant_override("separation", 10)
	scroll.add_child(_palette)

	for item in catalogue:
		var id := str(item.get("id", ""))
		var label_text := str(item.get("label", id))
		var cost := int(item.get("cost", 0))
		if cost > 0:
			label_text += " %d" % cost
		var b := _button(label_text, 20, Color(0.97, 0.94, 0.84))
		b.custom_minimum_size = Vector2(112, 130)
		# A short tap picks the thing. A sideways drag moves the row.
		b.button_down.connect(_on_card_down.bind(id))
		b.button_up.connect(_on_card_up.bind(id))
		var swatch := ColorRect.new()
		swatch.color = item.get("color", Color.WHITE)
		swatch.position = Vector2(30, 10)
		swatch.size = Vector2(52, 52)
		swatch.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(swatch)
		_palette.add_child(b)
		_cards[id] = b

	# Zoom, bottom right.
	var zoom_in := _button("+", 40, CARD)
	zoom_in.pressed.connect(func() -> void: zoom_pressed.emit(-1.0))
	_pin(zoom_in, 1.0, 1.0, -92.0, -170.0, -18.0, -96.0)
	add_child(zoom_in)
	_zoom_in = zoom_in

	var zoom_out := _button("−", 40, CARD)
	zoom_out.pressed.connect(func() -> void: zoom_pressed.emit(1.0))
	_pin(zoom_out, 1.0, 1.0, -92.0, -88.0, -18.0, -14.0)
	add_child(zoom_out)
	_zoom_out = zoom_out

## The bar that shows only in build mode: tool, floor kind and Done.
func _build_bar_row() -> HBoxContainer:
	var bar := HBoxContainer.new()
	bar.add_theme_constant_override("separation", 10)
	bar.visible = false
	bar.anchor_top = 1.0
	bar.anchor_bottom = 1.0
	bar.anchor_left = 0.0
	bar.anchor_right = 1.0
	bar.offset_left = 24.0
	bar.offset_right = -24.0
	bar.offset_top = -104.0
	bar.offset_bottom = -18.0
	bar.alignment = BoxContainer.ALIGNMENT_CENTER
	add_child(bar)

	for tool in ["floor", "wall"]:
		var b := _button(tool.capitalize(), 24, CARD)
		b.custom_minimum_size = Vector2(120, 0)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.pressed.connect(func() -> void: build_tool_pressed.emit(str(tool)))
		bar.add_child(b)
		_build_tools[str(tool)] = b

	for kind in ["wood", "stone", "carpet"]:
		var b := _button(kind.capitalize(), 24, CARD)
		b.custom_minimum_size = Vector2(120, 0)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.pressed.connect(func() -> void: build_kind_pressed.emit(str(kind)))
		bar.add_child(b)
		_build_kinds[str(kind)] = b

	var done := _button("Done", 28, GOOD.lerp(CARD, 0.2))
	done.custom_minimum_size = Vector2(140, 0)
	done.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	done.pressed.connect(func() -> void: build_done_pressed.emit())
	bar.add_child(done)
	return bar

## Hide the play controls and show the build bar, or the other way round.
func set_build_mode(on: bool) -> void:
	build_mode_on = on
	_chore_mow.visible = not on
	_chore_win.visible = not on
	_chore_mop.visible = not on
	_progress_bg.visible = false
	_scroll.visible = not on
	joystick.visible = not on
	_delete_button.visible = not on
	_home_button.visible = not on
	_build_button.visible = not on
	if _zoom_in != null:
		_zoom_in.visible = not on
	if _zoom_out != null:
		_zoom_out.visible = not on
	if on:
		_turn_button.visible = false
	_build_bar.visible = on

## One tool is bright, the other one is plain.
func set_build_tool(tool: String) -> void:
	for key in _build_tools:
		var b: Button = _build_tools[key]
		var bg := AMBER if str(key) == tool else CARD
		b.add_theme_stylebox_override("normal", _style(bg))
		b.add_theme_stylebox_override("hover", _style(bg))

## The chosen floor kind is bright. The kinds also show their colour when a
## floor tool is on.
func set_build_kind(kind: String) -> void:
	var colours := {
		"wood": Color(0.86, 0.79, 0.66),
		"stone": Color(0.84, 0.84, 0.82),
		"carpet": Color(0.62, 0.72, 0.86),
	}
	for key in _build_kinds:
		var b: Button = _build_kinds[key]
		var plain: Color = colours.get(str(key), CARD)
		var bg := AMBER if str(key) == kind else plain
		b.add_theme_stylebox_override("normal", _style(bg))
		b.add_theme_stylebox_override("hover", _style(bg.lightened(0.1)))

## The empty screen band between the top cards and the bottom bar, in pixels.
## The camera keeps the child inside this band, so the UI never hides him.
func free_band() -> Vector2:
	var h := get_viewport_rect().size.y
	return Vector2(180.0, maxf(300.0, h - 190.0))

func _on_card_down(id: String) -> void:
	_drag_id = id
	_drag_dx = 0.0
	_drag_from = int(_scroll.scroll_horizontal)

func _on_card_up(id: String) -> void:
	var dragged := absf(_drag_dx) > 12.0
	_drag_id = ""
	if dragged:
		return
	_on_prop_pressed(id)

func _input(event: InputEvent) -> void:
	if _drag_id == "" or _scroll == null:
		return
	if event is InputEventMouseMotion:
		var mm := event as InputEventMouseMotion
		_drag_dx += mm.relative.x
		if absf(_drag_dx) > 12.0:
			_scroll.scroll_horizontal = _drag_from - int(_drag_dx)

func _on_prop_pressed(id: String) -> void:
	# A second tap on the same card stops placing that thing.
	if _chosen == id:
		_chosen = ""
		_paint_cards()
		prop_picked.emit("")
		return
	_chosen = id
	_paint_cards()
	prop_picked.emit(id)

func _paint_cards() -> void:
	for id in _cards:
		var b: Button = _cards[id]
		var bg := AMBER if str(id) == _chosen else Color(0.97, 0.94, 0.84)
		b.add_theme_stylebox_override("normal", _style(bg))
		b.add_theme_stylebox_override("hover", _style(bg))
		b.add_theme_stylebox_override("pressed", _style(bg.darkened(0.12)))

func is_deleting() -> bool:
	return _delete_button != null and _delete_button.text == "Done"

func set_turn_visible(on: bool) -> void:
	if _turn_button != null:
		_turn_button.visible = on

func set_deleting(on: bool) -> void:
	if _delete_button == null:
		return
	_delete_button.text = "Done" if on else "Remove"
	var bg := GOOD.lerp(CARD, 0.25) if on else CARD
	_delete_button.add_theme_stylebox_override("normal", _style(bg))
	_delete_button.add_theme_stylebox_override("hover", _style(bg.lightened(0.1)))
	_chosen = ""
	_paint_cards()

func set_points(value: int) -> void:
	_points_label.text = str(value)

func set_hint(text: String) -> void:
	_hint.text = text
	_hint_bg.visible = text != ""

func set_mow_ready() -> void:
	_chore_mow.disabled = false
	_chore_mow.text = "Mow the lawn"
	_chore_mow.add_theme_stylebox_override("normal", _style(AMBER))
	_progress_bg.visible = false

func _set_progress(ratio: float) -> void:
	_progress_bg.visible = true
	_progress_fill.size.x = _progress_width * clampf(ratio, 0.0, 1.0)

func set_mowing(ratio: float) -> void:
	_chore_mow.disabled = true
	_chore_mow.text = "Mow the lawn"
	_set_progress(ratio)

func set_mow_done() -> void:
	_chore_mow.disabled = true
	_chore_mow.text = "Well done!"
	_chore_mow.add_theme_stylebox_override("normal", _style(GOOD.lerp(CARD, 0.35)))
	_chore_mow.add_theme_stylebox_override("disabled", _style(GOOD.lerp(CARD, 0.35)))
	_progress_bg.visible = false

func set_windows_ready() -> void:
	_chore_win.disabled = false
	_chore_win.text = "Windows"
	_chore_win.add_theme_stylebox_override("normal", _style(AMBER))

func set_windows_busy() -> void:
	_chore_win.disabled = true
	_chore_win.add_theme_stylebox_override("disabled", _style(AMBER.lerp(CARD, 0.45)))

func set_windows_done() -> void:
	_chore_win.disabled = true
	_chore_win.text = "Well done!"
	_chore_win.add_theme_stylebox_override("normal", _style(GOOD.lerp(CARD, 0.35)))
	_chore_win.add_theme_stylebox_override("disabled", _style(GOOD.lerp(CARD, 0.35)))

func set_mop_ready() -> void:
	_chore_mop.disabled = false
	_chore_mop.text = "Mop the floor"
	_chore_mop.add_theme_stylebox_override("normal", _style(AMBER))
	_progress_bg.visible = false

func set_mopping(ratio: float) -> void:
	_chore_mop.disabled = true
	_chore_mop.text = "Mop the floor"
	_set_progress(ratio)

func set_mop_done() -> void:
	_chore_mop.disabled = true
	_chore_mop.text = "Well done!"
	_chore_mop.add_theme_stylebox_override("normal", _style(GOOD.lerp(CARD, 0.35)))
	_chore_mop.add_theme_stylebox_override("disabled", _style(GOOD.lerp(CARD, 0.35)))
	_progress_bg.visible = false

func popup(text: String) -> void:
	_popup.text = text
	_popup.modulate.a = 1.0
	_popup.position.y = 260
	var tween := create_tween()
	tween.tween_property(_popup, "position:y", 200.0, 1.2)
	tween.parallel().tween_property(_popup, "modulate:a", 0.0, 1.2)
