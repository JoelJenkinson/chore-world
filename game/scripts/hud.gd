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
signal water_pressed
signal rake_pressed
signal weed_pressed
signal sweep_pressed
signal pick_pressed
signal edge_pressed
# Garden chores.
signal plantflowers_pressed
signal watertrees_pressed
signal compostplants_pressed
signal plantveg_pressed
signal watervedg_pressed
signal compostveg_pressed
signal harvestveg_pressed
signal storeveg_pressed
signal sellveg_pressed
signal planttree_pressed
signal prunebushes_pressed
signal harvestflowers_pressed
signal gutters_pressed
signal fire_pressed
signal repair_pressed
signal trash_pressed
signal dishes_pressed
signal sweepfloor_pressed
signal dust_pressed
signal makebed_pressed
signal simple_chore_pressed(id: String)
signal zoom_pressed(step: float)
signal delete_pressed
signal turn_pressed
signal home_pressed
signal me_pressed
signal tasks_pressed
signal build_pressed
signal build_done_pressed
signal build_tool_pressed(tool: String)
signal build_kind_pressed(kind: String)
signal build_category_pressed(category: String)
signal build_grow_pressed(side: String)

const CoinIcon := preload("res://scripts/coin_icon.gd")
const PadlockIcon := preload("res://scripts/padlock_icon.gd")

var joystick: Control
var _points_label: Label
var _coin: Control
var _tasks_button: Button
var _tasks_panel: Control
var _tasks_body: VBoxContainer
var _tasks_count: Label
# Chores the child cannot do yet: name -> short reason. The row is grey and
# has no Start button.
var _locks := {}
var _mow_state := "ready"
var _mow_ratio := 0.0
var _win_state := "ready"
var _mop_state := "ready"
# Yard chores.
var _water_state := "ready"
var _water_ratio := 0.0
var _rake_state := "ready"
var _rake_ratio := 0.0
var _weed_state := "ready"
var _weed_ratio := 0.0
var _sweep_state := "ready"
var _sweep_ratio := 0.0
var _pick_state := "ready"
var _pick_ratio := 0.0
var _edge_state := "ready"
var _edge_ratio := 0.0
# Garden chores.
var _plantflowers_state := "ready"
var _plantflowers_ratio := 0.0
var _watertrees_state := "ready"
var _watertrees_ratio := 0.0
var _compostplants_state := "ready"
var _compostplants_ratio := 0.0
var _plantveg_state := "ready"
var _plantveg_ratio := 0.0
var _watervedg_state := "ready"
var _watervedg_ratio := 0.0
var _compostveg_state := "ready"
var _compostveg_ratio := 0.0
var _harvestveg_state := "ready"
var _harvestveg_ratio := 0.0
var _storeveg_state := "ready"
var _storeveg_ratio := 0.0
var _sellveg_state := "ready"
var _sellveg_ratio := 0.0
var _planttree_state := "ready"
var _planttree_ratio := 0.0
var _prunebushes_state := "ready"
var _prunebushes_ratio := 0.0
var _harvestflowers_state := "ready"
var _harvestflowers_ratio := 0.0
# House chores.
var _gutters_state := "ready"
var _gutters_ratio := 0.0
var _fire_state := "ready"
var _fire_ratio := 0.0
var _repair_state := "ready"
var _repair_ratio := 0.0
var _trash_state := "ready"
var _trash_ratio := 0.0
var _dishes_state := "ready"
var _dishes_ratio := 0.0
var _sweepfloor_state := "ready"
var _sweepfloor_ratio := 0.0
var _dust_state := "ready"
var _dust_ratio := 0.0
var _makebed_state := "ready"
var _makebed_ratio := 0.0
# Generic simple chores (pet / farm / market).
var simple_chores: Array = []
var _simple_state: Dictionary = {}
var _mop_ratio := 0.0
var _hint_bg: Panel
var _progress_bg: ColorRect
var _progress_fill: ColorRect
var _hint: Label
var _popup: Label
var _popup_spend: Label
var _palette: HBoxContainer
var _progress_width := 586.0
var _scroll: ScrollContainer
var _cards := {}
var _card_cost := {}
var _points_now := 0
var _spend_overlay: Control
var _chosen := ""
var _drag_id := ""
var _drag_dx := 0.0
var _drag_from := 0
var _delete_button: Button
var _turn_button: Button
var _home_button: Button
var _build_button: Button
var _build_bar: VBoxContainer
var _me_button: Button
var _day_label: Label
var _day_dot: ColorRect

var _zoom_in: Button
var _zoom_out: Button
var _build_tools := {}
var _build_kinds := {}
var _build_cat := {}
var _build_grow: HBoxContainer
var _build_options: HBoxContainer
var _build_scroll: ScrollContainer
var _house_opts: Array[Button] = []
var _yard_opts := {}
var _yard_cost := {}
var build_category := "house"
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

	_coin = CoinIcon.new(24.0)
	_coin.position = Vector2(16, 18)
	badge.add_child(_coin)

	_points_label = _label("0", 44)
	_points_label.add_theme_constant_override("outline_size", 0)
	_points_label.position = Vector2(76, 4)
	_points_label.size = Vector2(190, 76)
	_points_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	badge.add_child(_points_label)

	# One Tasks button opens the task list (mow, windows, mop).
	_tasks_button = _button("Tasks", 26, AMBER)
	_tasks_button.pressed.connect(func() -> void: tasks_pressed.emit())
	_pin(_tasks_button, 0.0, 0.0, 294.0, 16.0, 474.0, 92.0)
	add_child(_tasks_button)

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

	# Day counter, top centre. A tiny light shows the time of day.
	var day_badge := Panel.new()
	day_badge.add_theme_stylebox_override("panel", _style(CARD, 20))
	day_badge.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_pin(day_badge, 0.5, 0.0, -78.0, 16.0, 78.0, 60.0)
	add_child(day_badge)

	var day_row := HBoxContainer.new()
	day_row.alignment = BoxContainer.ALIGNMENT_CENTER
	day_row.add_theme_constant_override("separation", 8)
	day_row.anchor_right = 1.0
	day_row.anchor_bottom = 1.0
	day_badge.add_child(day_row)

	_day_dot = ColorRect.new()
	_day_dot.color = Color(0.96, 0.78, 0.25)
	_day_dot.custom_minimum_size = Vector2(14, 14)
	_day_dot.size = Vector2(14, 14)
	day_row.add_child(_day_dot)

	_day_label = _label("Day 1", 20)
	_day_label.add_theme_constant_override("outline_size", 0)
	day_row.add_child(_day_label)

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

	# The same float in red for money that goes out: "-30".
	_popup_spend = _label("", 64, Color(0.86, 0.22, 0.2))
	_popup_spend.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_popup_spend.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_popup_spend.modulate.a = 0.0
	_pin(_popup_spend, 0.5, 0.4, 60.0, 40.0, 280.0, 130.0)
	add_child(_popup_spend)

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
	_build_button.pressed.connect(_on_build_button_pressed)
	_pin(_build_button, 1.0, 0.0, -204.0, 176.0, -24.0, 228.0)
	add_child(_build_button)

	# Me button: the character screen. Under Build.
	_me_button = _button("Me", 22, CARD)
	_me_button.pressed.connect(func() -> void: me_pressed.emit())
	_pin(_me_button, 1.0, 0.0, -204.0, 240.0, -24.0, 292.0)
	add_child(_me_button)

	_build_bar = _build_bar_row(catalogue)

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
		var b := _button(label_text, 20, Color(0.97, 0.94, 0.84))
		b.custom_minimum_size = Vector2(112, 130)
		# A short tap picks the thing. A sideways drag moves the row.
		b.button_down.connect(_on_card_down.bind(id))
		b.button_up.connect(_on_card_up.bind(id))
		var tex := _load_icon(_yard_icon_stem(id))
		if tex != null:
			b.text = ""
			var ir := TextureRect.new()
			ir.texture = tex
			ir.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			ir.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
			ir.position = Vector2(8, 4)
			ir.size = Vector2(96, 88)
			ir.mouse_filter = Control.MOUSE_FILTER_IGNORE
			b.add_child(ir)
		else:
			var swatch := ColorRect.new()
			swatch.color = item.get("color", Color.WHITE)
			swatch.position = Vector2(30, 10)
			swatch.size = Vector2(52, 52)
			swatch.mouse_filter = Control.MOUSE_FILTER_IGNORE
			b.add_child(swatch)
		_palette.add_child(b)
		_cards[id] = b
		if cost > 0:
			# A coin and a number say the price. No words needed.
			var price := HBoxContainer.new()
			price.alignment = BoxContainer.ALIGNMENT_CENTER
			price.add_theme_constant_override("separation", 4)
			price.position = Vector2(6, 94)
			price.size = Vector2(100, 30)
			price.mouse_filter = Control.MOUSE_FILTER_IGNORE
			price.add_child(CoinIcon.new(13.0))
			var amount := _label(str(cost), 22)
			amount.add_theme_constant_override("outline_size", 0)
			amount.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			price.add_child(amount)
			b.add_child(price)
			_card_cost[id] = cost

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

## The bar that shows only in build mode. It has two groups, **House first**
## and then Yard, the options of the chosen group, and Done. The two groups are
## told apart by a gap, a bright button and a colour, so a child needs no words.
func _build_bar_row(catalogue: Array) -> VBoxContainer:
	var panel := VBoxContainer.new()
	panel.add_theme_constant_override("separation", 6)
	panel.visible = false
	panel.anchor_left = 0.0
	panel.anchor_right = 1.0
	panel.anchor_top = 1.0
	panel.anchor_bottom = 1.0
	panel.offset_left = 24.0
	panel.offset_right = -24.0
	panel.offset_top = -196.0
	panel.offset_bottom = -12.0
	add_child(panel)

	# Top row: House, Yard, the grow buttons (house only) and Done.
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 12)
	panel.add_child(top)

	_build_cat["house"] = _button("House", 24, AMBER)
	_build_cat["yard"] = _button("Yard", 24, CARD)
	for key in ["house", "yard"]:
		var b: Button = _build_cat[key]
		b.custom_minimum_size = Vector2(150, 0)
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.pressed.connect(func() -> void: build_category_pressed.emit(str(key)))
		top.add_child(b)

	var gap := Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(gap)

	_build_grow = HBoxContainer.new()
	_build_grow.add_theme_constant_override("separation", 8)
	top.add_child(_build_grow)
	for side in ["front", "left", "right"]:
		var gb := _button(side.capitalize(), 20, CARD)
		gb.custom_minimum_size = Vector2(94, 0)
		gb.pressed.connect(func() -> void: build_grow_pressed.emit(str(side)))
		_build_grow.add_child(gb)

	var done := _button("Done", 28, GOOD.lerp(CARD, 0.2))
	done.custom_minimum_size = Vector2(140, 0)
	done.pressed.connect(func() -> void: build_done_pressed.emit())
	top.add_child(done)

	# The options of the chosen group, in a row that scrolls sideways.
	_build_scroll = ScrollContainer.new()
	_build_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	_build_scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_build_scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	panel.add_child(_build_scroll)

	_build_options = HBoxContainer.new()
	_build_options.add_theme_constant_override("separation", 8)
	_build_scroll.add_child(_build_options)

	# House options: the floor and the wall tools, the three floors, then the
	# furniture. Each one carries its own colour, so it reads as an icon.
	for tool in ["floor", "wall"]:
		var b := _button(tool.capitalize(), 22, CARD)
		b.custom_minimum_size = Vector2(118, 96)
		b.size_flags_vertical = Control.SIZE_EXPAND_FILL
		_fit_icon(b, _load_icon(tool))
		b.pressed.connect(func() -> void: build_tool_pressed.emit(str(tool)))
		_build_options.add_child(b)
		_build_tools[str(tool)] = b
		_house_opts.append(b)

	var kinds := {
		"wood": Color(0.86, 0.79, 0.66),
		"stone": Color(0.84, 0.84, 0.82),
		"carpet": Color(0.62, 0.72, 0.86),
		"table": Color(0.82, 0.72, 0.6),
		"chair": Color(0.85, 0.75, 0.62),
		"lamp": Color(0.98, 0.9, 0.65),
		"rug": Color(0.72, 0.8, 0.9),
		"bed": Color(0.9, 0.84, 0.74),
		"couch": Color(0.66, 0.6, 0.82),
		"desk": Color(0.76, 0.66, 0.55),
		"fireplace": Color(0.82, 0.55, 0.48),
		"dining": Color(0.82, 0.72, 0.6),
	}
	for kind in kinds:
		var b := _button(str(kind).capitalize(), 22, kinds[kind])
		b.custom_minimum_size = Vector2(118, 96)
		b.size_flags_vertical = Control.SIZE_EXPAND_FILL
		b.set_meta("bg", kinds[kind])
		_fit_icon(b, _load_icon(_house_kind_stem(str(kind))))
		b.pressed.connect(func() -> void: build_kind_pressed.emit(str(kind)))
		_build_options.add_child(b)
		_build_kinds[str(kind)] = b
		_house_opts.append(b)

	# Yard options: the same things as the item row, each on its own colour.
	for item in catalogue:
		var id := str(item.get("id", ""))
		var base: Color = item.get("color", Color.WHITE)
		var bg := base.lerp(Color(1, 1, 1), 0.55)
		var b := _button(str(item.get("label", id)), 20, bg)
		b.custom_minimum_size = Vector2(122, 108)
		b.size_flags_vertical = Control.SIZE_EXPAND_FILL
		b.set_meta("bg", bg)
		var cost := int(item.get("cost", 0))
		_fit_icon(b, _load_icon(_yard_icon_stem(id)), 26.0 if cost > 0 else 0.0)
		b.pressed.connect(func() -> void: _on_prop_pressed(str(id)))
		if cost > 0:
			var price := HBoxContainer.new()
			price.alignment = BoxContainer.ALIGNMENT_CENTER
			price.add_theme_constant_override("separation", 3)
			# The price sits on the bottom edge of the button, so it stays put.
			price.anchor_top = 1.0
			price.anchor_bottom = 1.0
			price.offset_left = 4.0
			price.offset_right = -4.0
			price.offset_top = -26.0
			price.offset_bottom = -2.0
			price.mouse_filter = Control.MOUSE_FILTER_IGNORE
			price.add_child(CoinIcon.new(10.0))
			var amount := _label(str(cost), 18)
			amount.add_theme_constant_override("outline_size", 0)
			amount.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			price.add_child(amount)
			b.add_child(price)
			_yard_cost[id] = cost
		_build_options.add_child(b)
		_yard_opts[id] = b
		b.visible = false

	return panel

## Put a picture on a button so it fills the button and keeps its shape. The
## picture grows and shrinks with the button, so no icon is cut off.
func _fit_icon(b: Button, tex: Texture2D, bottom_room := 0.0) -> void:
	if tex == null:
		return
	b.text = ""
	var ir := TextureRect.new()
	ir.texture = tex
	ir.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ir.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	ir.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	ir.offset_left = 4.0
	ir.offset_top = 4.0
	ir.offset_right = -4.0
	ir.offset_bottom = -(4.0 + bottom_room)
	ir.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(ir)

## Show one group of build options and brighten its button. House comes first.
func set_build_category(category: String) -> void:
	if not _build_cat.has(category):
		return
	build_category = category
	for key in _build_cat:
		var b: Button = _build_cat[key]
		var bg := AMBER if str(key) == category else CARD
		b.add_theme_stylebox_override("normal", _style(bg))
		b.add_theme_stylebox_override("hover", _style(bg))
	for b in _house_opts:
		b.visible = category == "house"
	for id in _yard_opts:
		var yb: Button = _yard_opts[id]
		yb.visible = category == "yard"
	if _build_grow != null:
		_build_grow.visible = category == "house"
	if _build_scroll != null:
		_build_scroll.scroll_horizontal = 0
	_paint_build_options()

## The chosen yard thing is bright, the same way in both rows.
func _paint_build_options() -> void:
	for id in _yard_opts:
		var b: Button = _yard_opts[id]
		var base: Color = b.get_meta("bg", CARD)
		var bg := AMBER if str(id) == _chosen else base
		b.add_theme_stylebox_override("normal", _style(bg))
		b.add_theme_stylebox_override("hover", _style(bg.lightened(0.1)))

## Hide the play controls and show the build bar, or the other way round.
func set_build_mode(on: bool) -> void:
	build_mode_on = on
	# Tasks and Me stay on screen in every mode, so the menu stays the same.
	_tasks_button.visible = true
	if _me_button != null:
		_me_button.visible = true
	_progress_bg.visible = false
	# In build mode the bar carries the yard thing row, so the play row hides.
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
		_chosen = ""
		_paint_cards()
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
	for key in _build_kinds:
		var b: Button = _build_kinds[key]
		var plain: Color = b.get_meta("bg", CARD)
		var bg := AMBER if str(key) == kind else plain
		b.add_theme_stylebox_override("normal", _style(bg))
		b.add_theme_stylebox_override("hover", _style(bg.lightened(0.1)))

## Load a small icon image from res://icons/<stem>.png. Returns null when the
## file is missing, so callers can fall back to the coloured swatch + words.
var _icon_cache := {}
func _load_icon(stem: String) -> Texture2D:
	if stem == "":
		return null
	if _icon_cache.has(stem):
		return _icon_cache[stem]
	var path := "res://icons/" + stem + ".png"
	var tex: Texture2D = null
	# In an exported build the source .png is not shipped; only the imported
	# texture is. load() resolves to that imported resource in both editor and
	# export, so try it first. Fall back to reading the raw file (editor only).
	var res := load(path)
	if res is Texture2D:
		tex = res
	if tex == null:
		var img := Image.new()
		if img.load(path) == OK:
			tex = ImageTexture.create_from_image(img)
	_icon_cache[stem] = tex
	return tex

func _yard_icon_stem(id: String) -> String:
	match id:
		"chair":
			return "chair_yard"
		"lamp":
			return "lamp_yard"
		"table":
			return "table_house"
		"sandbox":
			return "sandbox"
		_:
			return id

func _house_kind_stem(kind: String) -> String:
	match kind:
		"wood":
			return "wood"
		"stone":
			return "stone"
		"carpet":
			return "carpet"
		"table":
			return "table_house"
		"chair":
			return "chair_house"
		"lamp":
			return "lamp_house"
		"rug":
			return "rug"
		"bed":
			return "bed"
		"couch":
			return "couch"
		"desk":
			return "desk"
		"fireplace":
			return "fireplace"
		"dining":
			return "dining"
		_:
			return ""

## The picture for one chore. The tool the child holds is the picture, so a
## child who cannot read still knows what the row does.
func _chore_icon_stem(name: String) -> String:
	var n := name.to_lower()
	# Yard.
	if n.contains("mow"): return "lawnmower"
	if n.contains("water the lawn"): return "watering_can"
	if n.contains("rake"): return "rake"
	if n.contains("weed"): return "weed"
	if n.contains("sweep path"): return "broom"
	if n.contains("sticks"): return "sticks"
	if n.contains("edge"): return "edger"
	# Garden.
	if n.contains("plant flowers"): return "flowers"
	if n.contains("plant veg"): return "vegplot"
	if n.contains("plant a tree") or n.contains("plant tree"): return "tree"
	if n.contains("compost"): return "compost_bin"
	if n.contains("prune"): return "pruner"
	if n.contains("harvest flowers"): return "flowers"
	if n.contains("harvest veg"): return "basket"
	if n.contains("store veg"): return "shed"
	if n.contains("water"): return "watering_can"
	# House.
	if n.contains("window"): return "window"
	if n.contains("mop"): return "mop"
	if n.contains("gutter"): return "gutter"
	if n.contains("fire"): return "fire_extinguisher"
	if n.contains("repair"): return "hammer"
	if n.contains("trash"): return "trash_can"
	if n.contains("dish"): return "dishes"
	if n.contains("sweep"): return "broom"
	if n.contains("dust"): return "duster"
	if n.contains("bed"): return "bed"
	# Pets.
	if n.contains("wash the dog"): return "hose"
	if n.contains("play"): return "ball"
	if n.contains("pet the cat"): return "heart"
	if n.contains("litter"): return "litter"
	if n.contains("walk"): return "lead"
	if n.contains("clean fish"): return "sponge"
	if n.contains("fish"): return "fish_tank"
	# Farm animals.
	if n.contains("chicken") or n.contains("animal feed"): return "feed_sack"
	if n.contains("egg"): return "egg"
	if n.contains("milk"): return "churn"
	if n.contains("wool"): return "wool"
	if n.contains("shear"): return "pruner"
	if n.contains("truffle"): return "truffle"
	if n.contains("seed"): return "seeds"
	if n.contains("brush"): return "brush"
	if n.contains("manure"): return "barrow"
	if n.contains("feed pig"): return "bucket"
	if n.contains("feed"): return "hay"
	# Pets with a bowl, and anything sold at the stall.
	if n.contains("dog") or n.contains("cat"): return "bowl"
	if n.contains("sell") or n.contains("stall"): return "coin"
	return ""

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
	_paint_build_options()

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
	_points_now = value
	_points_label.text = str(value)
	_refresh_locks()

## A card the child cannot pay for yet is grey, so the price still reads.
func _refresh_locks() -> void:
	for id in _card_cost:
		var card: Button = _cards.get(id)
		if card != null:
			card.modulate = Color(0.62, 0.62, 0.62) if int(_card_cost[id]) > _points_now else Color.WHITE
	for id in _yard_cost:
		var yb: Button = _yard_opts.get(id)
		if yb != null:
			yb.modulate = Color(0.62, 0.62, 0.62) if int(_yard_cost[id]) > _points_now else Color.WHITE

func set_hint(text: String) -> void:
	_hint.text = text
	_hint_bg.visible = text != ""

func set_day(count: int, phase: String) -> void:
	if _day_label != null:
		_day_label.text = "Day %d" % count
	if _day_dot != null:
		var col := Color(0.96, 0.78, 0.25)
		if phase == "dusk":
			col = Color(0.95, 0.55, 0.2)
		elif phase == "dark":
			col = Color(0.35, 0.4, 0.7)
		_day_dot.color = col

func set_mow_ready() -> void:
	_mow_state = "ready"
	_mow_ratio = 0.0
	_progress_bg.visible = false
	_refresh_tasks_panel()

func _set_progress(ratio: float) -> void:
	_progress_bg.visible = true
	_progress_fill.size.x = _progress_width * clampf(ratio, 0.0, 1.0)

func set_mowing(ratio: float) -> void:
	_mow_state = "busy"
	_mow_ratio = ratio
	_set_progress(ratio)
	_refresh_tasks_panel()

func set_mow_done() -> void:
	_mow_state = "done"
	_mow_ratio = 1.0
	_progress_bg.visible = false
	_refresh_tasks_panel()

func set_windows_ready() -> void:
	_win_state = "ready"
	_refresh_tasks_panel()

func set_windows_busy(ratio: float = 0.0) -> void:
	_win_state = "busy"
	if ratio > 0.0:
		_set_progress(ratio)
	_refresh_tasks_panel()

func set_windows_done() -> void:
	_win_state = "done"
	_refresh_tasks_panel()

func set_mop_ready() -> void:
	_mop_state = "ready"
	_mop_ratio = 0.0
	_progress_bg.visible = false
	_refresh_tasks_panel()

func set_mopping(ratio: float) -> void:
	_mop_state = "busy"
	_mop_ratio = ratio
	_set_progress(ratio)
	_refresh_tasks_panel()

func set_mop_done() -> void:
	_mop_state = "done"
	_mop_ratio = 1.0
	_progress_bg.visible = false
	_refresh_tasks_panel()

# --- yard chore setters ------------------------------------------------------
func set_water_ready() -> void:
	_water_state = "ready"; _water_ratio = 0.0; _refresh_tasks_panel()
func set_watering(r: float) -> void:
	_water_state = "busy"; _water_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_water_done() -> void:
	_water_state = "done"; _water_ratio = 1.0; _progress_bg.visible = false; _refresh_tasks_panel()

func set_rake_ready() -> void:
	_rake_state = "ready"; _rake_ratio = 0.0; _refresh_tasks_panel()
func set_raking(r: float) -> void:
	_rake_state = "busy"; _rake_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_rake_done() -> void:
	_rake_state = "done"; _rake_ratio = 1.0; _progress_bg.visible = false; _refresh_tasks_panel()

func set_weed_ready() -> void:
	_weed_state = "ready"; _weed_ratio = 0.0; _refresh_tasks_panel()
func set_weeding(r: float) -> void:
	_weed_state = "busy"; _weed_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_weed_done() -> void:
	_weed_state = "done"; _weed_ratio = 1.0; _progress_bg.visible = false; _refresh_tasks_panel()

func set_sweep_ready() -> void:
	_sweep_state = "ready"; _sweep_ratio = 0.0; _refresh_tasks_panel()
func set_sweeping(r: float) -> void:
	_sweep_state = "busy"; _sweep_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_sweep_done() -> void:
	_sweep_state = "done"; _sweep_ratio = 1.0; _progress_bg.visible = false; _refresh_tasks_panel()

func set_pick_ready() -> void:
	_pick_state = "ready"; _pick_ratio = 0.0; _refresh_tasks_panel()
func set_picking(r: float) -> void:
	_pick_state = "busy"; _pick_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_pick_done() -> void:
	_pick_state = "done"; _pick_ratio = 1.0; _progress_bg.visible = false; _refresh_tasks_panel()

func set_edge_ready() -> void:
	_edge_state = "ready"; _edge_ratio = 0.0; _refresh_tasks_panel()
func set_edging(r: float) -> void:
	_edge_state = "busy"; _edge_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_edge_done() -> void:
	_edge_state = "done"; _edge_ratio = 1.0; _progress_bg.visible = false; _refresh_tasks_panel()

# --- garden chore setters (instant) -----------------------------------------
func set_plantflowers_ready() -> void:
	_plantflowers_state = "ready"; _refresh_tasks_panel()
func set_plantflowers_done() -> void:
	_plantflowers_state = "done"; _refresh_tasks_panel()
func set_watertrees_busy(ratio: float) -> void:
	_watertrees_state = "busy"; _watertrees_ratio = ratio; _refresh_tasks_panel()
func set_watertrees_ready() -> void:
	_watertrees_state = "ready"; _refresh_tasks_panel()
func set_watertrees_done() -> void:
	_watertrees_state = "done"; _refresh_tasks_panel()
func set_compostplants_busy(r: float) -> void:
	_compostplants_state = "busy"; _compostplants_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_compostplants_ready() -> void:
	_compostplants_state = "ready"; _refresh_tasks_panel()
func set_compostplants_done() -> void:
	_compostplants_state = "done"; _refresh_tasks_panel()
func set_plantveg_ready() -> void:
	_plantveg_state = "ready"; _refresh_tasks_panel()
func set_plantveg_done() -> void:
	_plantveg_state = "done"; _refresh_tasks_panel()
func set_watervedg_busy(r: float) -> void:
	_watervedg_state = "busy"; _watervedg_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_watervedg_ready() -> void:
	_watervedg_state = "ready"; _refresh_tasks_panel()
func set_watervedg_done() -> void:
	_watervedg_state = "done"; _refresh_tasks_panel()
func set_compostveg_busy(r: float) -> void:
	_compostveg_state = "busy"; _compostveg_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_compostveg_ready() -> void:
	_compostveg_state = "ready"; _refresh_tasks_panel()
func set_compostveg_done() -> void:
	_compostveg_state = "done"; _refresh_tasks_panel()
func set_harvestveg_busy(r: float) -> void:
	_harvestveg_state = "busy"; _harvestveg_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_harvestveg_ready() -> void:
	_harvestveg_state = "ready"; _refresh_tasks_panel()
func set_harvestveg_done() -> void:
	_harvestveg_state = "done"; _refresh_tasks_panel()
func set_storeveg_busy(r: float) -> void:
	_storeveg_state = "busy"; _storeveg_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_storeveg_ready() -> void:
	_storeveg_state = "ready"; _refresh_tasks_panel()
func set_storeveg_done() -> void:
	_storeveg_state = "done"; _refresh_tasks_panel()
func set_sellveg_ready() -> void:
	_sellveg_state = "ready"; _refresh_tasks_panel()
func set_sellveg_done() -> void:
	_sellveg_state = "done"; _refresh_tasks_panel()
func set_planttree_ready() -> void:
	_planttree_state = "ready"; _refresh_tasks_panel()
func set_planttree_done() -> void:
	_planttree_state = "done"; _refresh_tasks_panel()
func set_prunebushes_busy(r: float) -> void:
	_prunebushes_state = "busy"; _prunebushes_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_prunebushes_ready() -> void:
	_prunebushes_state = "ready"; _refresh_tasks_panel()
func set_prunebushes_done() -> void:
	_prunebushes_state = "done"; _refresh_tasks_panel()
func set_harvestflowers_busy(r: float) -> void:
	_harvestflowers_state = "busy"; _harvestflowers_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_harvestflowers_ready() -> void:
	_harvestflowers_state = "ready"; _refresh_tasks_panel()
func set_harvestflowers_done() -> void:
	_harvestflowers_state = "done"; _refresh_tasks_panel()

# --- house chore setters -----------------------------------------------------
func set_gutters_ready() -> void:
	_gutters_state = "ready"; _gutters_ratio = 0.0; _refresh_tasks_panel()
func set_gutters_busy(r: float) -> void:
	_gutters_state = "busy"; _gutters_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_gutters_done() -> void:
	_gutters_state = "done"; _gutters_ratio = 1.0; _progress_bg.visible = false; _refresh_tasks_panel()

func set_fire_ready() -> void:
	_fire_state = "ready"; _fire_ratio = 0.0; _refresh_tasks_panel()
func set_fire_busy(r: float) -> void:
	_fire_state = "busy"; _fire_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_fire_done() -> void:
	_fire_state = "done"; _fire_ratio = 1.0; _progress_bg.visible = false; _refresh_tasks_panel()

func set_repair_ready() -> void:
	_repair_state = "ready"; _repair_ratio = 0.0; _refresh_tasks_panel()
func set_repair_busy(r: float) -> void:
	_repair_state = "busy"; _repair_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_repair_done() -> void:
	_repair_state = "done"; _repair_ratio = 1.0; _progress_bg.visible = false; _refresh_tasks_panel()

func set_trash_ready() -> void:
	_trash_state = "ready"; _trash_ratio = 0.0; _refresh_tasks_panel()
func set_trash_busy(r: float) -> void:
	_trash_state = "busy"; _trash_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_trash_done() -> void:
	_trash_state = "done"; _trash_ratio = 1.0; _progress_bg.visible = false; _refresh_tasks_panel()

func set_dishes_ready() -> void:
	_dishes_state = "ready"; _dishes_ratio = 0.0; _refresh_tasks_panel()
func set_dishes_busy(r: float) -> void:
	_dishes_state = "busy"; _dishes_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_dishes_done() -> void:
	_dishes_state = "done"; _dishes_ratio = 1.0; _progress_bg.visible = false; _refresh_tasks_panel()

func set_sweepfloor_ready() -> void:
	_sweepfloor_state = "ready"; _sweepfloor_ratio = 0.0; _refresh_tasks_panel()
func set_sweepfloor_busy(r: float) -> void:
	_sweepfloor_state = "busy"; _sweepfloor_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_sweepfloor_done() -> void:
	_sweepfloor_state = "done"; _sweepfloor_ratio = 1.0; _progress_bg.visible = false; _refresh_tasks_panel()

func set_dust_ready() -> void:
	_dust_state = "ready"; _dust_ratio = 0.0; _refresh_tasks_panel()
func set_dust_busy(r: float) -> void:
	_dust_state = "busy"; _dust_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_dust_done() -> void:
	_dust_state = "done"; _dust_ratio = 1.0; _progress_bg.visible = false; _refresh_tasks_panel()

func set_makebed_ready() -> void:
	_makebed_state = "ready"; _makebed_ratio = 0.0; _refresh_tasks_panel()
func set_makebed_busy(r: float) -> void:
	_makebed_state = "busy"; _makebed_ratio = r; _set_progress(r); _refresh_tasks_panel()
func set_makebed_done() -> void:
	_makebed_state = "done"; _makebed_ratio = 1.0; _progress_bg.visible = false; _refresh_tasks_panel()

# --- generic simple chores --------------------------------------------------
func register_simple_chore(id: String, name: String, group := "Pets") -> void:
	for c in simple_chores:
		if str(c.get("id", "")) == id:
			return
	simple_chores.append({"id": id, "name": name, "group": group})
	if not _simple_state.has(id):
		_simple_state[id] = "ready"
	_refresh_tasks_panel()

func set_simple_done(id: String) -> void:
	_simple_state[id] = "done"
	_refresh_tasks_panel()

func set_simple_ready(id: String) -> void:
	_simple_state[id] = "ready"
	_refresh_tasks_panel()

func simple_state(id: String) -> String:
	return str(_simple_state.get(id, "ready"))

## The task list: all chores in one place.
func show_tasks() -> void:
	_show_tasks()

func _show_tasks() -> void:
	if _tasks_panel != null:
		return
	var panel := Control.new()
	panel.anchor_right = 1.0
	panel.anchor_bottom = 1.0
	panel.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(panel)
	_tasks_panel = panel

	var dim := ColorRect.new()
	dim.color = Color(0.10, 0.13, 0.18, 0.78)
	dim.anchor_right = 1.0
	dim.anchor_bottom = 1.0
	dim.mouse_filter = Control.MOUSE_FILTER_STOP
	dim.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed:
			_hide_tasks())
	panel.add_child(dim)

	var centre := CenterContainer.new()
	centre.anchor_right = 1.0
	centre.anchor_bottom = 1.0
	centre.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_child(centre)

	var screen := get_viewport_rect().size
	var box := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = CARD
	sb.set_corner_radius_all(26)
	sb.content_margin_left = 24.0
	sb.content_margin_right = 24.0
	sb.content_margin_top = 20.0
	sb.content_margin_bottom = 20.0
	sb.shadow_color = Color(0, 0, 0, 0.3)
	sb.shadow_size = 8
	box.add_theme_stylebox_override("panel", sb)
	# Never wider than the screen, so the box fits a phone in landscape.
	box.custom_minimum_size = Vector2(clampf(screen.x - 48.0, 300.0, 520.0), 0)
	centre.add_child(box)

	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 14)
	box.add_child(col)

	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 12)
	col.add_child(head)

	var title := Label.new()
	title.text = "Tasks"
	title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	title.add_theme_font_size_override("font_size", 36)
	title.add_theme_color_override("font_color", INK)
	head.add_child(title)

	_tasks_count = Label.new()
	_tasks_count.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	_tasks_count.add_theme_font_size_override("font_size", 24)
	_tasks_count.add_theme_color_override("font_color", GOOD.darkened(0.2))
	head.add_child(_tasks_count)

	# The list is long, so it scrolls. One category after the other. The height
	# is what is left of a short phone screen after the title, the count and
	# the Close button, so the box never runs off the edge of a phone.
	var scroll := ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.vertical_scroll_mode = ScrollContainer.SCROLL_MODE_AUTO
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.custom_minimum_size = Vector2(0, clampf(screen.y - 216.0, 84.0, 600.0))
	col.add_child(scroll)

	_tasks_body = VBoxContainer.new()
	_tasks_body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_tasks_body.add_theme_constant_override("separation", 6)
	scroll.add_child(_tasks_body)

	_fill_tasks()

	var close := _button("Close", 26, CARD)
	close.pressed.connect(_hide_tasks)
	col.add_child(close)

## The picture for one chore, so the world can float it over the place where
## the job is done.
func icon_for_chore(chore_name: String) -> Texture2D:
	return _load_icon(_chore_icon_stem(chore_name))

func _hide_tasks() -> void:
	if _tasks_panel != null:
		_tasks_panel.queue_free()
		_tasks_panel = null
		_tasks_body = null
		_tasks_count = null

func _refresh_tasks_panel() -> void:
	_fill_tasks()

## Fill the task list from the current chore states. The list is grouped by
## category, so a child can find a chore without reading a long flat list.
func _fill_tasks() -> void:
	if _tasks_body == null:
		return
	# Take the old rows out at once, then free them on the next frame, so a
	# refresh inside a button press cannot free the button under the finger.
	for c in _tasks_body.get_children():
		_tasks_body.remove_child(c)
		c.queue_free()
	var total := 0
	var done := 0
	var hidden := 0
	for group in _chore_groups():
		var title := str(group[0])
		var rows: Array = group[1]
		if rows.is_empty():
			continue
		var open_rows: Array = []
		for r in rows:
			var row: Array = r
			var state := str(row[1])
			# A job that waits for a thing the child must buy first is not
			# shown at all. One small padlock row at the end says how many
			# jobs are waiting, so the list stays short and clear.
			if _locks.has(str(row[0])) and state != "done":
				hidden += 1
				continue
			total += 1
			if state == "done":
				done += 1
			open_rows.append(row)
		if open_rows.is_empty():
			continue
		_tasks_body.add_child(_group_header(title))
		for row in open_rows:
			_tasks_body.add_child(_task_row(str(row[0]), str(row[1]), float(row[2]), row[3], 0))
	if hidden > 0:
		_tasks_body.add_child(_hidden_row(hidden))
	if _tasks_count != null:
		_tasks_count.text = "%d of %d done" % [done, total]

## All chores in one place: [category, rows]. A row is [name, state, ratio, act].
func _chore_groups() -> Array:
	var groups := [
		["Yard", [
			_chore("Mow the lawn", _mow_state, _mow_ratio, mow_pressed),
			_chore("Water the lawn", _water_state, _water_ratio, water_pressed),
			_chore("Rake leaves", _rake_state, _rake_ratio, rake_pressed),
			_chore("Weed beds", _weed_state, _weed_ratio, weed_pressed),
			_chore("Sweep path", _sweep_state, _sweep_ratio, sweep_pressed),
			_chore("Pick up sticks", _pick_state, _pick_ratio, pick_pressed),
			_chore("Edge the lawn", _edge_state, _edge_ratio, edge_pressed),
		]],
		["Garden", [
			_chore("Plant flowers", _plantflowers_state, _plantflowers_ratio, plantflowers_pressed),
			_chore("Water trees", _watertrees_state, _watertrees_ratio, watertrees_pressed),
			_chore("Compost plants", _compostplants_state, _compostplants_ratio, compostplants_pressed),
			_chore("Plant veg", _plantveg_state, _plantveg_ratio, plantveg_pressed),
			_chore("Water veg", _watervedg_state, _watervedg_ratio, watervedg_pressed),
			_chore("Compost veg", _compostveg_state, _compostveg_ratio, compostveg_pressed),
			_chore("Harvest veg", _harvestveg_state, _harvestveg_ratio, harvestveg_pressed),
			_chore("Store veg", _storeveg_state, _storeveg_ratio, storeveg_pressed),
			_chore("Sell veg", _sellveg_state, _sellveg_ratio, sellveg_pressed),
			_chore("Plant a tree", _planttree_state, _planttree_ratio, planttree_pressed),
			_chore("Prune bushes", _prunebushes_state, _prunebushes_ratio, prunebushes_pressed),
			_chore("Harvest flowers", _harvestflowers_state, _harvestflowers_ratio, harvestflowers_pressed),
		]],
		["House", [
			_chore("Windows", _win_state, 0.0, windows_pressed),
			_chore("Mop the floor", _mop_state, _mop_ratio, mop_pressed),
			_chore("Clean gutters", _gutters_state, _gutters_ratio, gutters_pressed),
			_chore("Put out fire", _fire_state, _fire_ratio, fire_pressed),
			_chore("Repair house", _repair_state, _repair_ratio, repair_pressed),
			_chore("Take out trash", _trash_state, _trash_ratio, trash_pressed),
			_chore("Wash dishes", _dishes_state, _dishes_ratio, dishes_pressed),
			_chore("Sweep floor", _sweepfloor_state, _sweepfloor_ratio, sweepfloor_pressed),
			_chore("Dust furniture", _dust_state, _dust_ratio, dust_pressed),
			_chore("Make the bed", _makebed_state, _makebed_ratio, makebed_pressed),
		]],
	]
	# Pet, farm and market chores come from main.gd, with their group name.
	var extra := {}
	for c in simple_chores:
		var cid := str(c.get("id", ""))
		var cname := str(c.get("name", cid))
		var cgroup := str(c.get("group", "Pets"))
		if not extra.has(cgroup):
			extra[cgroup] = []
		(extra[cgroup] as Array).append(_chore_id(cname, str(_simple_state.get(cid, "ready")), cid))
	for key in ["Pets", "Farm", "Market"]:
		if extra.has(key):
			groups.append([key, extra[key]])
	for key in extra:
		if not ["Pets", "Farm", "Market"].has(key):
			groups.append([str(key), extra[key]])
	return groups

## One row with a signal that takes no argument.
func _chore(name: String, state: String, ratio: float, sig: Signal) -> Array:
	return [name, state, ratio, func() -> void:
		sig.emit()
		_hide_tasks()]

## One row for a simple chore, which sends its id.
func _chore_id(name: String, state: String, id: String) -> Array:
	return [name, state, 0.0, func() -> void:
		simple_chore_pressed.emit(id)
		_hide_tasks()]

## Jobs that wait for a thing the child must buy first. A padlock and a count
## say that more jobs are there, with no words.
func _hidden_row(count: int) -> Control:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	row.custom_minimum_size = Vector2(0, 52)
	row.add_child(PadlockIcon.new(24.0))
	var lbl := _label("+%d" % count, 24, Color(0.55, 0.52, 0.47))
	lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(lbl)
	return row

func _group_header(text: String) -> Control:
	var l := Label.new()
	l.text = text
	l.custom_minimum_size = Vector2(0, 38)
	l.vertical_alignment = VERTICAL_ALIGNMENT_BOTTOM
	l.add_theme_font_size_override("font_size", 26)
	l.add_theme_color_override("font_color", Color(0.45, 0.32, 0.16))
	return l

## Tell the list which chores are not open yet. The value is the price of the
## thing the child needs, in points, or 0 when the thing costs nothing.
func set_chore_locks(map: Dictionary) -> void:
	_locks = map.duplicate()
	_refresh_tasks_panel()

## One chore: the name, its state, a bar while it runs, and a Start button.
## Rows are tall enough for a child's finger.
func _task_row(name: String, state: String, ratio: float, on_start: Callable, cost := 0) -> Control:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	row.custom_minimum_size = Vector2(0, 52)
	var ticon := _load_icon(_chore_icon_stem(name))
	if ticon != null:
		var tir := TextureRect.new()
		tir.texture = ticon
		tir.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		tir.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		tir.custom_minimum_size = Vector2(44, 44)
		tir.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_child(tir)
	var lbl := _label(name, 24)
	if state == "locked":
		# Grey says: not now. The reason sits next to it.
		lbl.add_theme_color_override("font_color", Color(0.55, 0.52, 0.47))
		lbl.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0))
	lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	row.add_child(lbl)
	if state == "locked":
		# Only the price shows, as a coin and a number. No words.
		if cost > 0:
			var price := HBoxContainer.new()
			price.alignment = BoxContainer.ALIGNMENT_END
			# The price sits at the right edge of the row, so it never runs off.
			price.size_flags_horizontal = Control.SIZE_SHRINK_END
			price.add_theme_constant_override("separation", 5)
			price.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			price.add_child(CoinIcon.new(13.0))
			var amount := _label(str(cost), 22, Color(0.55, 0.52, 0.47))
			amount.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			amount.add_theme_constant_override("outline_size", 0)
			price.add_child(amount)
			row.add_child(price)
		return row
	if state == "busy":
		var bar := ProgressBar.new()
		bar.min_value = 0.0
		bar.max_value = 1.0
		bar.value = clampf(ratio, 0.0, 1.0)
		bar.show_percentage = false
		bar.custom_minimum_size = Vector2(140, 18)
		bar.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		bar.add_theme_stylebox_override("background", _style(Color(0, 0, 0, 0.12), 8))
		bar.add_theme_stylebox_override("fill", _style(GOOD, 8))
		row.add_child(bar)
	var status := Label.new()
	var status_text := "Ready"
	var status_color := Color(0.62, 0.42, 0.05)
	if state == "busy":
		status_text = "Doing"
	elif state == "done":
		status_text = "Well done!"
		status_color = GOOD.darkened(0.2)
	status.text = status_text
	status.add_theme_font_size_override("font_size", 22)
	status.custom_minimum_size = Vector2(150, 0)
	status.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	status.add_theme_font_size_override("font_size", 22)
	status.add_theme_color_override("font_color", status_color)
	row.add_child(status)
	if state == "ready":
		var b := _button("Start", 22, AMBER)
		b.custom_minimum_size = Vector2(104, 0)
		b.pressed.connect(on_start)
		row.add_child(b)
	return row

var _pin_overlay: Control
var _pin_mode := ""
var _pin_buffer := ""
var _pin_first := ""
var _pin_title: Label
var _pin_display: Label
var _pin_error: Label

func _on_build_button_pressed() -> void:
	build_pressed.emit()

func _show_pin_overlay(mode: String) -> void:
	if _pin_overlay != null:
		return
	_pin_mode = mode
	_pin_buffer = ""
	_pin_first = ""
	var overlay := Control.new()
	overlay.anchor_right = 1.0
	overlay.anchor_bottom = 1.0
	overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(overlay)
	_pin_overlay = overlay

	var dim := ColorRect.new()
	dim.color = Color(0.10, 0.13, 0.18, 0.84)
	dim.anchor_right = 1.0
	dim.anchor_bottom = 1.0
	dim.mouse_filter = Control.MOUSE_FILTER_STOP
	dim.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed:
			_hide_pin_overlay())
	overlay.add_child(dim)

	var centre := CenterContainer.new()
	centre.anchor_right = 1.0
	centre.anchor_bottom = 1.0
	centre.mouse_filter = Control.MOUSE_FILTER_IGNORE
	overlay.add_child(centre)

	var box := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = CARD
	sb.set_corner_radius_all(26)
	sb.content_margin_left = 24.0
	sb.content_margin_right = 24.0
	sb.content_margin_top = 20.0
	sb.content_margin_bottom = 20.0
	sb.shadow_color = Color(0, 0, 0, 0.3)
	sb.shadow_size = 8
	box.add_theme_stylebox_override("panel", sb)
	box.custom_minimum_size = Vector2(420, 0)
	centre.add_child(box)

	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 12)
	box.add_child(col)

	_pin_title = Label.new()
	_pin_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_pin_title.add_theme_font_size_override("font_size", 30)
	_pin_title.add_theme_color_override("font_color", INK)
	col.add_child(_pin_title)

	_pin_display = Label.new()
	_pin_display.text = ""
	_pin_display.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_pin_display.add_theme_font_size_override("font_size", 44)
	_pin_display.add_theme_color_override("font_color", INK)
	col.add_child(_pin_display)

	_pin_error = Label.new()
	_pin_error.text = ""
	_pin_error.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_pin_error.add_theme_font_size_override("font_size", 20)
	_pin_error.add_theme_color_override("font_color", Color(0.85, 0.2, 0.2))
	col.add_child(_pin_error)

	_refresh_pin_title()

	# Keypad.
	var keys := [["1","2","3"],["4","5","6"],["7","8","9"], ["Clear","0","OK"]]
	for row_keys in keys:
		var row := HBoxContainer.new()
		row.alignment = BoxContainer.ALIGNMENT_CENTER
		row.add_theme_constant_override("separation", 10)
		col.add_child(row)
		for k in row_keys:
			var kb := _button(str(k), 28, CARD)
			kb.custom_minimum_size = Vector2(100, 60)
			if str(k) == "Clear":
				kb.pressed.connect(_pin_clear)
			elif str(k) == "OK":
				kb.pressed.connect(_pin_ok)
			else:
				var digit := str(k)
				kb.pressed.connect(func() -> void: _pin_key(digit))
			row.add_child(kb)

	var cancel := _button("Cancel", 22, CARD)
	cancel.pressed.connect(_hide_pin_overlay)
	col.add_child(cancel)

func _hide_pin_overlay() -> void:
	if _pin_overlay != null:
		_pin_overlay.queue_free()
		_pin_overlay = null

func _refresh_pin_title() -> void:
	if _pin_title == null:
		return
	if _pin_mode == "set":
		if _pin_first == "":
			_pin_title.text = "Set a parent PIN (4 digits)"
		else:
			_pin_title.text = "Enter the PIN again"
	else:
		_pin_title.text = "Enter parent PIN"
	_pin_display.text = "*".repeat(_pin_buffer.length())

func _pin_key(digit: String) -> void:
	if _pin_buffer.length() >= 4:
		return
	_pin_buffer += digit
	_pin_error.text = ""
	_refresh_pin_title()

func _pin_clear() -> void:
	_pin_buffer = ""
	_pin_error.text = ""
	_refresh_pin_title()

func _pin_ok() -> void:
	if _pin_buffer.length() != 4:
		_pin_error.text = "Enter 4 digits."
		return
	if _pin_mode == "set":
		if _pin_first == "":
			_pin_first = _pin_buffer
			_pin_buffer = ""
			_refresh_pin_title()
			return
		if _pin_buffer != _pin_first:
			_pin_error.text = "The two PINs do not match."
			_pin_first = ""
			_pin_buffer = ""
			_refresh_pin_title()
			return
		Save.set_parent_pin(_pin_buffer)
		_hide_pin_overlay()
		build_pressed.emit()
	else:
		if _pin_buffer == Save.parent_pin():
			_hide_pin_overlay()
			build_pressed.emit()
		else:
			_pin_error.text = "Wrong PIN. Try again."
			_pin_buffer = ""
			_refresh_pin_title()

func popup(text: String) -> void:
	_popup.text = text
	_popup.modulate.a = 1.0
	_popup.position.y = 260
	var tween := create_tween()
	tween.tween_property(_popup, "position:y", 200.0, 1.2)
	tween.parallel().tween_property(_popup, "modulate:a", 0.0, 1.2)

## Points spent float up in red, the same way points earned float up in green.
func popup_spend(amount: int) -> void:
	_popup_spend.text = "-%d" % amount
	_popup_spend.modulate.a = 1.0
	_popup_spend.position.y = 280
	var tween := create_tween()
	tween.tween_property(_popup_spend, "position:y", 220.0, 1.2)
	tween.parallel().tween_property(_popup_spend, "modulate:a", 0.0, 1.2)

## The shop question: "Spend 30 points?" The child says Yes or No. Nothing
## is spent until Yes is tapped.
func confirm_spend(cost: int, thing: String, on_yes: Callable) -> void:
	if _spend_overlay != null:
		return
	var overlay := Control.new()
	overlay.anchor_right = 1.0
	overlay.anchor_bottom = 1.0
	overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(overlay)
	_spend_overlay = overlay

	var dim := ColorRect.new()
	dim.color = Color(0.10, 0.13, 0.18, 0.7)
	dim.anchor_right = 1.0
	dim.anchor_bottom = 1.0
	dim.mouse_filter = Control.MOUSE_FILTER_STOP
	dim.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and (ev as InputEventMouseButton).pressed:
			_close_spend())
	overlay.add_child(dim)

	var centre := CenterContainer.new()
	centre.anchor_right = 1.0
	centre.anchor_bottom = 1.0
	centre.mouse_filter = Control.MOUSE_FILTER_IGNORE
	overlay.add_child(centre)

	var box := PanelContainer.new()
	box.add_theme_stylebox_override("panel", _style(CARD, 26))
	centre.add_child(box)

	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 10)
	box.add_child(col)

	var title := _label("Spend %d points?" % cost, 34)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	col.add_child(title)

	if thing != "":
		var sub := _label(thing, 24, Color(0.4, 0.34, 0.26))
		sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		col.add_child(sub)

	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 14)
	col.add_child(row)

	var yes := _button("Yes", 28, GOOD.lerp(CARD, 0.3))
	yes.custom_minimum_size = Vector2(130, 56)
	yes.pressed.connect(func() -> void:
		_close_spend()
		on_yes.call())
	row.add_child(yes)

	var no := _button("No", 28, CARD)
	no.custom_minimum_size = Vector2(130, 56)
	no.pressed.connect(_close_spend)
	row.add_child(no)

func _close_spend() -> void:
	if _spend_overlay != null:
		_spend_overlay.queue_free()
		_spend_overlay = null
