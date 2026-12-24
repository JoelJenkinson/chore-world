extends Control
## The home picker. Shows the house layouts from data/house.json as cards, with
## a small drawing of the house and the plot. It runs at the first start, and
## again when the Home button is tapped.

signal layout_picked(id: String)
signal closed

const INK := Color(0.16, 0.13, 0.1)
const CARD := Color(1.0, 0.97, 0.88, 0.97)
const AMBER := Color(0.95, 0.72, 0.25)
const PLAIN := Color(0.9, 0.86, 0.74)

var _first := true
var _current := ""
var _confirm: Control

func _ready() -> void:
	anchor_right = 1.0
	anchor_bottom = 1.0
	mouse_filter = Control.MOUSE_FILTER_STOP
	visible = false

func open(layouts: Dictionary, current: String, first_start: bool) -> void:
	_first = first_start
	_current = current
	_confirm = null
	for c in get_children():
		c.queue_free()
	visible = true

	var dim := ColorRect.new()
	dim.color = Color(0.10, 0.13, 0.18, 0.84)
	dim.anchor_right = 1.0
	dim.anchor_bottom = 1.0
	dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(dim)

	var centre := CenterContainer.new()
	centre.anchor_right = 1.0
	centre.anchor_bottom = 1.0
	centre.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(centre)

	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 26)
	col.mouse_filter = Control.MOUSE_FILTER_IGNORE
	centre.add_child(col)

	var title := Label.new()
	title.text = "Pick your home"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 46)
	title.add_theme_color_override("font_color", Color(1.0, 0.97, 0.88))
	col.add_child(title)

	var cards := HBoxContainer.new()
	cards.add_theme_constant_override("separation", 26)
	cards.alignment = BoxContainer.ALIGNMENT_CENTER
	col.add_child(cards)
	for id in layouts:
		cards.add_child(_make_card(str(id), layouts[id]))

	if not _first:
		var back := _button("Back to play", 26, CARD)
		back.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		back.pressed.connect(func() -> void: closed.emit())
		col.add_child(back)

func _style(bg: Color, radius: int = 22) -> StyleBoxFlat:
	var s := StyleBoxFlat.new()
	s.bg_color = bg
	s.set_corner_radius_all(radius)
	s.content_margin_left = 14.0
	s.content_margin_right = 14.0
	s.content_margin_top = 10.0
	s.content_margin_bottom = 10.0
	s.shadow_color = Color(0, 0, 0, 0.18)
	s.shadow_size = 4
	return s

func _button(text: String, font_size: int, bg: Color) -> Button:
	var b := Button.new()
	b.text = text
	b.add_theme_font_size_override("font_size", font_size)
	b.add_theme_color_override("font_color", INK)
	b.add_theme_stylebox_override("normal", _style(bg))
	b.add_theme_stylebox_override("hover", _style(bg.lightened(0.1)))
	b.add_theme_stylebox_override("pressed", _style(bg.darkened(0.12)))
	b.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	b.focus_mode = Control.FOCUS_NONE
	return b

func _make_card(id: String, layout: Dictionary) -> Control:
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(356, 452)
	var sb := StyleBoxFlat.new()
	sb.bg_color = CARD
	sb.set_corner_radius_all(26)
	sb.content_margin_left = 18.0
	sb.content_margin_right = 18.0
	sb.content_margin_top = 18.0
	sb.content_margin_bottom = 18.0
	sb.shadow_color = Color(0, 0, 0, 0.25)
	sb.shadow_size = 6
	panel.add_theme_stylebox_override("panel", sb)

	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 10)
	panel.add_child(col)

	var preview := PlanPreview.new(layout)
	preview.custom_minimum_size = Vector2(320, 214)
	col.add_child(preview)

	var name_label := Label.new()
	name_label.text = str(layout.get("label", id))
	name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	name_label.add_theme_font_size_override("font_size", 34)
	name_label.add_theme_color_override("font_color", INK)
	col.add_child(name_label)

	var note := Label.new()
	note.text = str(layout.get("note", ""))
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.add_theme_font_size_override("font_size", 21)
	note.add_theme_color_override("font_color", INK)
	note.size_flags_vertical = Control.SIZE_EXPAND_FILL
	col.add_child(note)

	var text := "Start here"
	var bg := AMBER
	if not _first:
		if id == _current:
			text = "You live here"
		else:
			text = "Start a new home"
			bg = PLAIN
	var b := _button(text, 26, bg)
	b.pressed.connect(_on_pick.bind(id))
	col.add_child(b)
	return panel

func _on_pick(id: String) -> void:
	if _first:
		layout_picked.emit(id)
		return
	if id == _current:
		closed.emit()
		return
	_ask(id)

func _ask(id: String) -> void:
	if _confirm != null:
		return
	_confirm = Control.new()
	_confirm.anchor_right = 1.0
	_confirm.anchor_bottom = 1.0
	_confirm.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(_confirm)

	var dim := ColorRect.new()
	dim.color = Color(0.05, 0.06, 0.09, 0.6)
	dim.anchor_right = 1.0
	dim.anchor_bottom = 1.0
	dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_confirm.add_child(dim)

	var centre := CenterContainer.new()
	centre.anchor_right = 1.0
	centre.anchor_bottom = 1.0
	centre.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_confirm.add_child(centre)

	var panel := PanelContainer.new()
	var sb := StyleBoxFlat.new()
	sb.bg_color = CARD
	sb.set_corner_radius_all(26)
	sb.content_margin_left = 36.0
	sb.content_margin_right = 36.0
	sb.content_margin_top = 28.0
	sb.content_margin_bottom = 28.0
	sb.shadow_color = Color(0, 0, 0, 0.3)
	sb.shadow_size = 8
	panel.add_theme_stylebox_override("panel", sb)
	centre.add_child(panel)

	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 22)
	panel.add_child(col)

	var l := Label.new()
	l.text = "Start a new home here?\nYour points go back to 30."
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.add_theme_font_size_override("font_size", 30)
	l.add_theme_color_override("font_color", INK)
	col.add_child(l)

	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 20)
	col.add_child(row)

	var yes := _button("Yes, start again", 28, AMBER)
	yes.pressed.connect(func() -> void: layout_picked.emit(id))
	row.add_child(yes)

	var no := _button("No", 28, PLAIN)
	no.pressed.connect(func() -> void:
		if _confirm != null:
			_confirm.queue_free()
			_confirm = null)
	row.add_child(no)

## A small plan drawing: the plot (green), the lawn (darker green), the house
## floor cells, the walls, and the door (yellow).
class PlanPreview extends Control:
	const KINDS := {
		"wood": [Color(0.86, 0.79, 0.66), Color(0.66, 0.57, 0.44)],
		"stone": [Color(0.84, 0.84, 0.82), Color(0.68, 0.68, 0.66)],
		"carpet": [Color(0.62, 0.72, 0.86), Color(0.52, 0.62, 0.78)],
	}
	const TW := 2.28
	const TD := 1.8

	var layout: Dictionary = {}

	func _init(l: Dictionary) -> void:
		layout = l
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _pt(x: float, z: float, p: Dictionary) -> Vector2:
		return Vector2(p.ox + (x - p.px0) * p.s, p.oy + (z - p.pz0) * p.s)

	func _rect(x: float, z: float, w: float, d: float, p: Dictionary) -> Rect2:
		return Rect2(_pt(x, z, p), Vector2(w * p.s, d * p.s))

	func _draw() -> void:
		var cols := int(layout.get("cols", 5))
		var rows := int(layout.get("rows", 3))
		var half_w := cols * TW * 0.5
		var half_d := rows * TD * 0.5
		var hz := float(layout.get("house_z", -25.0))
		var yard := float(layout.get("yard_cells", 9)) * 2.0
		var px0 := -yard
		var pz0 := hz - half_d - 0.45
		var dx := yard - px0
		var dz := yard - pz0
		var s := minf(size.x / dx, size.y / dz)
		var p := {
			"s": s,
			"px0": px0,
			"pz0": pz0,
			"ox": (size.x - dx * s) * 0.5,
			"oy": (size.y - dz * s) * 0.5,
		}
		# The plot.
		draw_rect(_rect(px0, pz0, dx, dz, p), Color(0.45, 0.72, 0.40))
		# The lawn.
		var lawn: Dictionary = layout.get("lawn", {})
		var lx := float(lawn.get("x", -12.0))
		var lz := float(lawn.get("z", -8.0))
		var lw := float(lawn.get("cols", 6)) * float(lawn.get("cell", 4.0))
		var ld := float(lawn.get("rows", 4)) * float(lawn.get("cell", 4.0))
		draw_rect(_rect(lx, lz, lw, ld, p), Color(0.36, 0.66, 0.28))
		# Floor cells.
		var floor_data: Variant = layout.get("floor", "wood")
		for fz in rows:
			for fx in cols:
				var kind := str(floor_data) if typeof(floor_data) == TYPE_STRING else str(floor_data[fz * cols + fx])
				var pair: Array = KINDS.get(kind, KINDS["wood"])
				var c: Color = pair[(fx + fz) % 2]
				draw_rect(_rect(-half_w + fx * TW, hz - half_d + fz * TD, TW, TD, p), c)
		# Roof garden: a green square on the roof.
		if bool(layout.get("roof_garden", false)):
			draw_rect(_rect(-half_w + 1.0, hz - half_d + 0.8, cols * TW - 2.0, rows * TD - 1.6, p), Color(0.33, 0.6, 0.3))
		# Walls.
		var wc := Color(0.28, 0.20, 0.14)
		var x0 := -half_w - 0.15
		var x1 := half_w + 0.15
		var z0 := hz - half_d - 0.15
		var z1 := hz + half_d + 0.15
		draw_rect(_rect(x0, z0, x1 - x0, z1 - z0, p), wc, false, 4.0)
		for e in layout.get("inner_walls_v", []):
			var i := int(e[0])
			var j := int(e[1])
			var wx := -half_w + i * TW
			draw_line(_pt(wx, hz - half_d + j * TD, p), _pt(wx, hz - half_d + (j + 1) * TD, p), wc, 4.0)
		for e in layout.get("inner_walls_h", []):
			var i := int(e[0])
			var j := int(e[1])
			var wz := hz - half_d + j * TD
			draw_line(_pt(-half_w + i * TW, wz, p), _pt(-half_w + (i + 1) * TW, wz, p), wc, 4.0)
		# Door.
		var door_x := float(layout.get("door_x", 0.0))
		draw_line(_pt(door_x - 0.9, z1, p), _pt(door_x + 0.9, z1, p), Color(0.95, 0.72, 0.25), 6.0)
