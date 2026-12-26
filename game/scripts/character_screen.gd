extends Control
## The "Me" screen. The child sees a live 3D character on a turntable and taps
## items to wear them. Free starter items cost 0; locked ones cost points.

signal avatar_changed(avatar: Dictionary)
signal closed

const CoinIcon := preload("res://scripts/coin_icon.gd")

var _avatar: Dictionary = {}
var _category := "hair"
var _char_root: Node3D
var _preview_visual: Node3D

var _tab_buttons := {}
var _item_container: VBoxContainer
var _color_container: VBoxContainer
var _points_label: Label

const CATEGORIES := ["hair", "top", "bottom", "shoes", "hat", "colour"]

func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP

	# Dim.
	var dim := ColorRect.new()
	dim.color = Color(0.10, 0.13, 0.18, 0.84)
	dim.anchor_right = 1.0
	dim.anchor_bottom = 1.0
	dim.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(dim)

	var centre := CenterContainer.new()
	centre.anchor_right = 1.0
	centre.anchor_bottom = 1.0
	centre.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(centre)

	var panel := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(1.0, 0.97, 0.88, 0.98)
	sb.set_corner_radius_all(26)
	sb.content_margin_left = 18.0
	sb.content_margin_right = 18.0
	sb.content_margin_top = 18.0
	sb.content_margin_bottom = 18.0
	sb.shadow_color = Color(0, 0, 0, 0.3)
	sb.shadow_size = 8
	panel.add_theme_stylebox_override("panel", sb)
	panel.custom_minimum_size = Vector2(920, 520)
	centre.add_child(panel)

	var root_vbox := VBoxContainer.new()
	root_vbox.add_theme_constant_override("separation", 12)
	panel.add_child(root_vbox)

	var title := Label.new()
	title.text = "Me"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 40)
	title.add_theme_color_override("font_color", Color(0.16, 0.13, 0.1))
	root_vbox.add_child(title)

	var body := HBoxContainer.new()
	body.add_theme_constant_override("separation", 16)
	body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	root_vbox.add_child(body)

	# Left: 3D preview.
	var preview_box := VBoxContainer.new()
	preview_box.custom_minimum_size = Vector2(340, 0)
	body.add_child(preview_box)

	var svc := SubViewportContainer.new()
	svc.stretch = true
	svc.custom_minimum_size = Vector2(320, 400)
	preview_box.add_child(svc)

	var sub := SubViewport.new()
	sub.size = Vector2i(320, 400)
	sub.transparent_bg = true
	svc.add_child(sub)

	var world := Node3D.new()
	sub.add_child(world)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-40, -30, 0)
	sun.light_energy = 1.1
	world.add_child(sun)

	var amb := WorldEnvironment.new()
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.85, 0.9, 0.95)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.9, 0.9, 0.95)
	env.ambient_light_energy = 0.6
	amb.environment = env
	world.add_child(amb)

	var cam := Camera3D.new()
	cam.position = Vector3(0, 1.1, 3.2)
	cam.look_at(Vector3(0, 1.0, 0))
	world.add_child(cam)

	_char_root = Node3D.new()
	world.add_child(_char_root)

	# Points label.
	_points_label = Label.new()
	_points_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_points_label.add_theme_font_size_override("font_size", 28)
	_points_label.add_theme_color_override("font_color", Color(0.12, 0.10, 0.08))
	preview_box.add_child(_points_label)

	# Right: tabs + items.
	var right := VBoxContainer.new()
	right.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	right.add_theme_constant_override("separation", 10)
	body.add_child(right)

	var tabs := HBoxContainer.new()
	tabs.add_theme_constant_override("separation", 6)
	right.add_child(tabs)

	var tab_names := {"hair": "Hair", "top": "Top", "bottom": "Bottom", "shoes": "Shoes", "hat": "Hat", "colour": "Colour"}
	for cat in CATEGORIES:
		var b := Button.new()
		b.text = tab_names[cat]
		b.custom_minimum_size = Vector2(96, 40)
		b.add_theme_font_size_override("font_size", 20)
		b.add_theme_color_override("font_color", Color(0.16, 0.13, 0.1))
		_style_button(b, Color(0.97, 0.94, 0.84))
		b.pressed.connect(_on_tab.bind(cat))
		tabs.add_child(b)
		_tab_buttons[cat] = b

	var scroll := ScrollContainer.new()
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	right.add_child(scroll)

	_item_container = VBoxContainer.new()
	_item_container.add_theme_constant_override("separation", 8)
	_item_container.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	scroll.add_child(_item_container)

	_color_container = VBoxContainer.new()
	_color_container.add_theme_constant_override("separation", 8)
	_color_container.visible = false
	scroll.add_child(_color_container)

	# Done button.
	var done := Button.new()
	done.text = "Done"
	done.custom_minimum_size = Vector2(0, 48)
	done.add_theme_font_size_override("font_size", 24)
	done.add_theme_color_override("font_color", Color(0.16, 0.13, 0.1))
	_style_button(done, Color(0.47, 0.72, 0.43))
	done.pressed.connect(_on_done)
	root_vbox.add_child(done)

func open(avatar: Dictionary) -> void:
	var AvatarScript := preload("res://scripts/avatar.gd")
	_avatar = avatar.duplicate(true)
	if not _avatar.has("skin"):
		_avatar = AvatarScript.default_avatar()
	_rebuild_preview()
	_refresh_points()
	_show_category(_category)

func _process(_delta: float) -> void:
	if _char_root != null:
		_char_root.rotation_degrees.y += 40.0 * _delta

func _rebuild_preview() -> void:
	var AvatarScript := preload("res://scripts/avatar.gd")
	if _preview_visual != null:
		_preview_visual.queue_free()
		_preview_visual = null
	_preview_visual = AvatarScript.build(_avatar)
	_char_root.add_child(_preview_visual)

func _refresh_points() -> void:
	if _points_label != null:
		_points_label.text = "Points: %d" % Save.points()

func _show_category(cat: String) -> void:
	_category = cat
	for key in _tab_buttons:
		var b: Button = _tab_buttons[key]
		var bg := Color(0.95, 0.72, 0.25) if str(key) == cat else Color(0.97, 0.94, 0.84)
		b.add_theme_stylebox_override("normal", _style_box(bg))
	# Clear containers.
	for c in _item_container.get_children():
		c.queue_free()
	for c in _color_container.get_children():
		c.queue_free()
	if cat == "colour":
		_item_container.visible = false
		_color_container.visible = true
		_build_colour_options()
	else:
		_item_container.visible = true
		_color_container.visible = false
		_build_item_list(cat)

func _build_item_list(cat: String) -> void:
	var AvatarScript := preload("res://scripts/avatar.gd")
	var list: Array = []
	match cat:
		"hair": list = AvatarScript.HAIR_STYLES
		"top": list = AvatarScript.TOPS
		"bottom": list = AvatarScript.BOTTOMS
		"shoes": list = AvatarScript.SHOES
		"hat": list = AvatarScript.HATS
	for item in list:
		var id := str(item.get("id", ""))
		var row := HBoxContainer.new()
		row.add_theme_constant_override("separation", 10)
		_item_container.add_child(row)

		var swatch := ColorRect.new()
		swatch.custom_minimum_size = Vector2(40, 40)
		var swatch_color: Color = item.get("color", Color.WHITE)
		if cat == "hair":
			# Hair styles have no colour of their own; show the current hair
			# colour so the tile is not a blank white square.
			var tones: Array = AvatarScript.HAIR_COLORS
			var tone := clampi(int(_avatar.get("hair_color", 0)), 0, tones.size() - 1)
			swatch_color = tones[tone]
		swatch.color = swatch_color
		row.add_child(swatch)

		var lbl := Label.new()
		lbl.text = str(item.get("label", id))
		lbl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		lbl.add_theme_font_size_override("font_size", 24)
		lbl.add_theme_color_override("font_color", Color(0.12, 0.10, 0.08))
		row.add_child(lbl)

		var owned := Save.is_owned(id)
		var cost := int(item.get("cost", 0))
		if not owned and cost > 0:
			# The price is a coin and a number, the same as everywhere else.
			var price := HBoxContainer.new()
			price.add_theme_constant_override("separation", 4)
			price.size_flags_vertical = Control.SIZE_SHRINK_CENTER
			price.add_child(CoinIcon.new(12.0))
			var amount := Label.new()
			amount.text = str(cost)
			amount.add_theme_font_size_override("font_size", 20)
			amount.add_theme_color_override("font_color", Color(0.12, 0.10, 0.08))
			price.add_child(amount)
			row.add_child(price)

		var btn := Button.new()
		var current_id := str(_avatar.get(_cat_key(cat), ""))
		btn.text = "Wear" if owned else "Buy"
		btn.custom_minimum_size = Vector2(90, 0)
		btn.add_theme_font_size_override("font_size", 20)
		btn.add_theme_color_override("font_color", Color(0.16, 0.13, 0.1))
		_style_button(btn, Color(0.95, 0.72, 0.25) if owned else Color(0.88, 0.84, 0.74))
		btn.pressed.connect(_on_item_tap.bind(cat, id, cost, owned))
		row.add_child(btn)

		# Highlight current.
		if id == current_id:
			var hl := Label.new()
			hl.text = " (worn)"
			hl.add_theme_font_size_override("font_size", 18)
			hl.add_theme_color_override("font_color", Color(0.25, 0.62, 0.22))
			row.add_child(hl)

func _cat_key(cat: String) -> String:
	match cat:
		"hair": return "hair"
		"top": return "top"
		"bottom": return "bottom"
		"shoes": return "shoes"
		"hat": return "hat"
	return cat

func _build_colour_options() -> void:
	# Skin tone.
	var skin_lbl := Label.new()
	skin_lbl.text = "Skin tone"
	skin_lbl.add_theme_font_size_override("font_size", 24)
	_color_container.add_child(skin_lbl)
	var skin_row := HBoxContainer.new()
	skin_row.add_theme_constant_override("separation", 8)
	_color_container.add_child(skin_row)
	var AvatarScript := preload("res://scripts/avatar.gd")
	for i in AvatarScript.SKIN_TONES.size():
		var col: Color = AvatarScript.SKIN_TONES[i]
		var b := Button.new()
		b.custom_minimum_size = Vector2(52, 52)
		var sb := StyleBoxFlat.new()
		sb.bg_color = col
		sb.set_corner_radius_all(8)
		b.add_theme_stylebox_override("normal", sb)
		b.add_theme_stylebox_override("hover", sb)
		b.pressed.connect(_on_skin.bind(i))
		skin_row.add_child(b)

	# Hair colour.
	var hair_lbl := Label.new()
	hair_lbl.text = "Hair colour"
	hair_lbl.add_theme_font_size_override("font_size", 24)
	_color_container.add_child(hair_lbl)
	var hair_row := HBoxContainer.new()
	hair_row.add_theme_constant_override("separation", 8)
	_color_container.add_child(hair_row)
	for i in AvatarScript.HAIR_COLORS.size():
		var col: Color = AvatarScript.HAIR_COLORS[i]
		var b := Button.new()
		b.custom_minimum_size = Vector2(52, 52)
		var sb := StyleBoxFlat.new()
		sb.bg_color = col
		sb.set_corner_radius_all(8)
		b.add_theme_stylebox_override("normal", sb)
		b.add_theme_stylebox_override("hover", sb)
		b.pressed.connect(_on_hair_color.bind(i))
		hair_row.add_child(b)

func _on_tab(cat: String) -> void:
	_show_category(cat)

func _on_skin(idx: int) -> void:
	_avatar["skin"] = idx
	_rebuild_preview()
	_emit_change()

func _on_hair_color(idx: int) -> void:
	_avatar["hair_color"] = idx
	_rebuild_preview()
	_emit_change()

func _on_item_tap(cat: String, id: String, cost: int, owned: bool) -> void:
	var key := _cat_key(cat)
	if owned:
		_avatar[key] = id
		_rebuild_preview()
		_emit_change()
		return
	# Need to buy.
	if cost <= 0:
		_avatar[key] = id
		_rebuild_preview()
		_emit_change()
		return
	if Save.points() < cost:
		_show_message("You need %d points." % cost)
		return
	# Confirm.
	_confirm_buy(cat, id, cost, key)

func _confirm_buy(cat: String, id: String, cost: int, key: String) -> void:
	var overlay := Control.new()
	overlay.anchor_right = 1.0
	overlay.anchor_bottom = 1.0
	overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(overlay)

	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.5)
	dim.anchor_right = 1.0
	dim.anchor_bottom = 1.0
	dim.mouse_filter = Control.MOUSE_FILTER_STOP
	overlay.add_child(dim)

	var centre := CenterContainer.new()
	centre.anchor_right = 1.0
	centre.anchor_bottom = 1.0
	centre.mouse_filter = Control.MOUSE_FILTER_IGNORE
	overlay.add_child(centre)

	var box := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = Color(1.0, 0.97, 0.88, 0.98)
	sb.set_corner_radius_all(20)
	sb.content_margin_left = 20.0
	sb.content_margin_right = 20.0
	sb.content_margin_top = 16.0
	sb.content_margin_bottom = 16.0
	box.add_theme_stylebox_override("panel", sb)
	centre.add_child(box)

	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 12)
	box.add_child(col)

	var lbl := Label.new()
	lbl.text = "Spend %d points?" % cost
	lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl.add_theme_font_size_override("font_size", 30)
	col.add_child(lbl)

	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 12)
	col.add_child(row)

	var yes := Button.new()
	yes.text = "Yes"
	yes.custom_minimum_size = Vector2(100, 44)
	yes.pressed.connect(func() -> void:
		if Save.spend(cost, "buy " + id):
			Save.own(id)
			_avatar[key] = id
			_rebuild_preview()
			_emit_change()
			_refresh_points()
			_show_category(_category)
			_flash_spend(cost)
		overlay.queue_free())
	row.add_child(yes)

	var no := Button.new()
	no.text = "No"
	no.custom_minimum_size = Vector2(100, 44)
	no.pressed.connect(func() -> void: overlay.queue_free())
	row.add_child(no)

## The red "-30" that floats up when points are spent, like the green "+10".
func _flash_spend(amount: int) -> void:
	var lbl := Label.new()
	lbl.text = "-%d" % amount
	lbl.add_theme_font_size_override("font_size", 54)
	lbl.add_theme_color_override("font_color", Color(0.86, 0.22, 0.2))
	lbl.add_theme_color_override("font_outline_color", Color(1, 1, 1, 0.9))
	lbl.add_theme_constant_override("outline_size", 6)
	lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	lbl.size = Vector2(200, 80)
	lbl.position = Vector2(size.x * 0.5 - 100.0, size.y * 0.5 - 200.0)
	add_child(lbl)
	var t := create_tween()
	t.tween_property(lbl, "position:y", lbl.position.y - 90.0, 1.2)
	t.parallel().tween_property(lbl, "modulate:a", 0.0, 1.2)
	t.tween_callback(lbl.queue_free)

func _emit_change() -> void:
	avatar_changed.emit(_avatar.duplicate(true))

func _show_message(text: String) -> void:
	# Simple hint via a temporary label.
	var lbl := Label.new()
	lbl.text = text
	lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	lbl.add_theme_font_size_override("font_size", 24)
	lbl.add_theme_color_override("font_color", Color(0.85, 0.2, 0.2))
	_item_container.add_child(lbl)

func _on_done() -> void:
	_emit_change()
	closed.emit()

func _style_box(bg: Color) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = bg
	s.set_corner_radius_all(12)
	s.content_margin_left = 10.0
	s.content_margin_right = 10.0
	s.content_margin_top = 6.0
	s.content_margin_bottom = 6.0
	return s

func _style_button(b: Button, bg: Color) -> void:
	b.add_theme_stylebox_override("normal", _style_box(bg))
	b.add_theme_stylebox_override("hover", _style_box(bg.lightened(0.08)))
	b.add_theme_stylebox_override("pressed", _style_box(bg.darkened(0.12)))
	b.add_theme_stylebox_override("disabled", _style_box(bg.lerp(Color(0.9, 0.88, 0.82), 0.5)))
	b.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	b.focus_mode = Control.FOCUS_NONE
