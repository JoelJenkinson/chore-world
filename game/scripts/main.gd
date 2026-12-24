extends Node3D
## Phase 1 slice: one flat yard, a 20-prop build tool, one child, and mowing.
##
## Only what the slice needs. No accounts, no coins, no parent app.
## Save shape already has room for the wallet log (scripts/save.gd).

const CELL := 2.0
const MOW_POINTS := 10
const WINDOWS_POINTS := 10
const MOP_POINTS := 10
const FIRST_DAY_POINTS := 30
const MOW_CHORE := "mow"
const WINDOWS_CHORE := "windows"
const MOP_CHORE := "mop"
const WINDOW_DIRTY := Color(0.62, 0.55, 0.42)
const WINDOW_CLEAN := Color(0.55, 0.78, 0.93)
const FLOOR_LIGHT := Color(0.86, 0.79, 0.66)
const FLOOR_DARK := Color(0.66, 0.57, 0.44)
const FLOOR_DIRTY_LIGHT := Color(0.5, 0.42, 0.3)
const FLOOR_DIRTY_DARK := Color(0.37, 0.3, 0.21)
const TILE_W := 2.28
const TILE_D := 1.8
const LAYOUTS_PATH := "res://data/house.json"
const FLOOR_KINDS := {
	"wood": [Color(0.86, 0.79, 0.66), Color(0.66, 0.57, 0.44)],
	"stone": [Color(0.84, 0.84, 0.82), Color(0.68, 0.68, 0.66)],
	"carpet": [Color(0.62, 0.72, 0.86), Color(0.52, 0.62, 0.78)],
}

const CATALOGUE := [
	{"id": "tree", "label": "Tree", "color": Color(0.24, 0.55, 0.24), "parts": [
		{"shape": "box", "size": Vector3(0.5, 2.0, 0.5), "pos": Vector3(0, 1.0, 0), "color": Color(0.42, 0.29, 0.18)},
		{"shape": "cone", "size": Vector3(1.8, 3.6, 1.8), "pos": Vector3(0, 3.2, 0), "color": Color(0.24, 0.55, 0.24)}]},
	{"id": "bush", "label": "Bush", "color": Color(0.3, 0.6, 0.3), "parts": [
		{"shape": "sphere", "size": Vector3(1.2, 1.2, 1.2), "pos": Vector3(0, 1.0, 0), "color": Color(0.3, 0.6, 0.3)}]},
	{"id": "flowers", "label": "Flowers", "color": Color(0.95, 0.5, 0.65), "parts": [
		{"shape": "box", "size": Vector3(3.0, 0.35, 1.5), "pos": Vector3(0, 0.18, 0), "color": Color(0.42, 0.29, 0.18)},
		{"shape": "box", "size": Vector3(2.7, 0.2, 1.2), "pos": Vector3(0, 0.42, 0), "color": Color(0.95, 0.5, 0.65)}]},
	{"id": "fence", "label": "Fence", "color": Color(0.93, 0.9, 0.82), "parts": [
		{"shape": "box", "size": Vector3(2.0, 1.2, 0.18), "pos": Vector3(0, 0.6, 0), "color": Color(0.93, 0.9, 0.82)}]},
	{"id": "rock", "label": "Rock", "color": Color(0.6, 0.6, 0.62), "parts": [
		{"shape": "sphere", "size": Vector3(1.0, 1.0, 1.0), "pos": Vector3(0, 0.8, 0), "color": Color(0.6, 0.6, 0.62)}]},
	{"id": "bench", "label": "Bench", "color": Color(0.62, 0.42, 0.24), "parts": [
		{"shape": "box", "size": Vector3(2.2, 0.18, 0.8), "pos": Vector3(0, 0.55, 0), "color": Color(0.62, 0.42, 0.24)},
		{"shape": "box", "size": Vector3(2.2, 0.55, 0.15), "pos": Vector3(0, 0.9, -0.32), "color": Color(0.62, 0.42, 0.24)}]},
	{"id": "table", "label": "Table", "color": Color(0.7, 0.5, 0.3), "parts": [
		{"shape": "box", "size": Vector3(1.8, 0.15, 1.2), "pos": Vector3(0, 0.8, 0), "color": Color(0.7, 0.5, 0.3)},
		{"shape": "cyl", "size": Vector3(0.16, 0.8, 0.16), "pos": Vector3(0, 0.4, 0), "color": Color(0.5, 0.36, 0.22)}]},
	{"id": "chair", "label": "Chair", "color": Color(0.75, 0.55, 0.35), "parts": [
		{"shape": "box", "size": Vector3(0.9, 0.15, 0.9), "pos": Vector3(0, 0.5, 0), "color": Color(0.75, 0.55, 0.35)},
		{"shape": "box", "size": Vector3(0.9, 0.7, 0.14), "pos": Vector3(0, 0.85, -0.38), "color": Color(0.75, 0.55, 0.35)}]},
	{"id": "lamp", "label": "Lamp", "color": Color(0.98, 0.86, 0.45), "parts": [
		{"shape": "box", "size": Vector3(0.2, 3.2, 0.2), "pos": Vector3(0, 1.6, 0), "color": Color(0.35, 0.35, 0.4)},
		{"shape": "sphere", "size": Vector3(0.38, 0.38, 0.38), "pos": Vector3(0, 3.3, 0), "color": Color(0.98, 0.86, 0.45)}]},
	{"id": "ball", "label": "Ball", "color": Color(0.9, 0.3, 0.3), "parts": [
		{"shape": "sphere", "size": Vector3(0.5, 0.5, 0.5), "pos": Vector3(0, 0.5, 0), "color": Color(0.9, 0.3, 0.3)}]},
	{"id": "sandbox", "label": "Sand", "color": Color(0.93, 0.85, 0.6), "parts": [
		{"shape": "box", "size": Vector3(3.0, 0.35, 3.0), "pos": Vector3(0, 0.2, 0), "color": Color(0.93, 0.85, 0.6)}]},
	{"id": "swing", "label": "Swing", "color": Color(0.85, 0.4, 0.35), "parts": [
		{"shape": "box", "size": Vector3(3.2, 0.2, 0.2), "pos": Vector3(0, 2.3, 0), "color": Color(0.85, 0.4, 0.35)},
		{"shape": "box", "size": Vector3(1.2, 0.15, 0.5), "pos": Vector3(0, 1.2, 0), "color": Color(0.6, 0.45, 0.3)}]},
	{"id": "shed", "label": "Shed", "color": Color(0.55, 0.4, 0.28), "parts": [
		{"shape": "box", "size": Vector3(3.0, 2.4, 3.0), "pos": Vector3(0, 1.2, 0), "color": Color(0.55, 0.4, 0.28)},
		{"shape": "box", "size": Vector3(3.6, 0.35, 3.6), "pos": Vector3(0, 2.5, 0), "color": Color(0.38, 0.24, 0.2)}]},
	{"id": "vegplot", "label": "Veg", "color": Color(0.45, 0.55, 0.25), "parts": [
		{"shape": "box", "size": Vector3(3.0, 0.35, 2.0), "pos": Vector3(0, 0.2, 0), "color": Color(0.42, 0.29, 0.18)},
		{"shape": "box", "size": Vector3(2.6, 0.2, 1.6), "pos": Vector3(0, 0.45, 0), "color": Color(0.35, 0.55, 0.25)}]},
	{"id": "barrel", "label": "Barrel", "color": Color(0.35, 0.5, 0.7), "parts": [
		{"shape": "cyl", "size": Vector3(0.5, 1.1, 0.5), "pos": Vector3(0, 0.55, 0), "color": Color(0.35, 0.5, 0.7)}]},
	{"id": "well", "label": "Well", "color": Color(0.7, 0.7, 0.7), "parts": [
		{"shape": "cyl", "size": Vector3(1.1, 1.0, 1.1), "pos": Vector3(0, 0.5, 0), "color": Color(0.7, 0.7, 0.7)},
		{"shape": "cone", "size": Vector3(1.3, 1.0, 1.3), "pos": Vector3(0, 1.5, 0), "color": Color(0.5, 0.3, 0.25)}]},
	{"id": "sign", "label": "Sign", "color": Color(0.85, 0.7, 0.4), "parts": [
		{"shape": "box", "size": Vector3(0.2, 2.0, 0.2), "pos": Vector3(0, 1.0, 0), "color": Color(0.42, 0.29, 0.18)},
		{"shape": "box", "size": Vector3(1.4, 0.8, 0.12), "pos": Vector3(0, 1.85, 0), "color": Color(0.85, 0.7, 0.4)}]},
	{"id": "doghouse", "label": "Dog", "color": Color(0.8, 0.4, 0.35), "parts": [
		{"shape": "box", "size": Vector3(1.6, 1.3, 1.5), "pos": Vector3(0, 0.65, 0), "color": Color(0.8, 0.4, 0.35)},
		{"shape": "cone", "size": Vector3(1.2, 0.8, 1.2), "pos": Vector3(0, 1.55, 0), "color": Color(0.4, 0.25, 0.2)}]},
	{"id": "pool", "label": "Pool", "color": Color(0.4, 0.7, 0.9), "parts": [
		{"shape": "cyl", "size": Vector3(1.8, 0.4, 1.8), "pos": Vector3(0, 0.2, 0), "color": Color(0.4, 0.7, 0.9)}]},
	{"id": "hay", "label": "Hay", "color": Color(0.9, 0.8, 0.35), "parts": [
		{"shape": "box", "size": Vector3(1.7, 1.2, 1.2), "pos": Vector3(0, 0.6, 0), "color": Color(0.9, 0.8, 0.35)}]},
	# One chicken, and it comes in a chicken coop. Costs points to place.
	{"id": "chicken", "label": "Chicken", "color": Color(0.98, 0.96, 0.9), "cost": 30, "parts": [
		{"shape": "box", "size": Vector3(1.3, 0.85, 1.1), "pos": Vector3(0, 0.43, -0.15), "color": Color(0.72, 0.5, 0.3)},
		{"shape": "cone", "size": Vector3(0.95, 0.65, 0.95), "pos": Vector3(0, 1.15, -0.15), "color": Color(0.55, 0.3, 0.25)},
		{"shape": "box", "size": Vector3(0.42, 0.45, 0.06), "pos": Vector3(0, 0.4, 0.42), "color": Color(0.25, 0.17, 0.12)},
		{"shape": "sphere", "size": Vector3(0.24, 0.24, 0.24), "pos": Vector3(0, 0.28, 0.68), "color": Color(0.98, 0.96, 0.9)},
		{"shape": "sphere", "size": Vector3(0.15, 0.15, 0.15), "pos": Vector3(0, 0.52, 0.78), "color": Color(0.98, 0.96, 0.9)},
		{"shape": "box", "size": Vector3(0.1, 0.06, 0.1), "pos": Vector3(0, 0.5, 0.93), "color": Color(0.95, 0.65, 0.2)},
		{"shape": "box", "size": Vector3(0.06, 0.08, 0.1), "pos": Vector3(0, 0.66, 0.76), "color": Color(0.85, 0.25, 0.22)}]},
]

## Which props stop the child. Flat or low things (flowers, ball, sand, pool)
## are left out on purpose, so the child can walk over them.
## Height covers the whole drawn prop, so a tap on any part of it (leaves too)
## hits the box. Only the footprint matters for walking, so tall boxes are fine.
const BLOCK := {
	"tree": Vector3(2.0, 5.0, 2.0),
	"bush": Vector3(1.2, 1.8, 1.2),
	"fence": Vector3(2.0, 1.4, 0.3),
	"rock": Vector3(2.0, 1.8, 2.0),
	"bench": Vector3(2.2, 1.2, 0.9),
	"table": Vector3(1.8, 1.0, 1.2),
	"chair": Vector3(0.9, 1.3, 0.9),
	"lamp": Vector3(0.4, 3.6, 0.4),
	"swing": Vector3(3.2, 2.6, 0.6),
	"shed": Vector3(3.0, 2.8, 3.0),
	"vegplot": Vector3(3.0, 0.6, 2.0),
	"barrel": Vector3(1.0, 1.1, 1.0),
	"well": Vector3(2.6, 2.0, 2.6),
	"sign": Vector3(1.5, 2.3, 0.4),
	"doghouse": Vector3(2.0, 2.0, 2.0),
	"hay": Vector3(1.7, 1.2, 1.2),
	"chicken": Vector3(1.4, 1.6, 1.6),
}

var player: CharacterBody3D
var camera: Camera3D
var hud: Control
var ghost: Node3D
var selected_id := ""
var occupied := {}
var lawn_tiles := {}
var lawn_tufts := {}
var mowing := false
var cleaning := false
var mopping := false
var deleting := false
var floor_tiles := {}
var floor_clean := {}
var prop_nodes := {}
var window_meshes: Array[MeshInstance3D] = []
# The chosen home layout (data/house.json) and the numbers taken from it.
var layouts := {}
var plan := {}
var layout_menu: Control
var house_cols := 5
var house_rows := 3
var half_w := 5.7
var half_d := 2.7
var house_z := -25.0
var wall_height := 3.2
var door_x := 0.0
var yard_cells := 9
var lawn_x := -12.0
var lawn_z := -8.0
var lawn_cols := 6
var lawn_rows := 4
var lawn_cell := 4.0
var player_min := Vector2(-21.0, -27.3)
var player_max := Vector2(21.0, 21.0)
var house_front: Node3D
var house_roof: Node3D
var door_pivot: Node3D
var door_body: StaticBody3D
var door_open := false
var inside := false
var door_hint_on := false
var rot_step := 0
var cam_offset := Vector3(0.0, 6.7, 21.0)
# Build mode: the adult changes the floor and the walls from a top-down view.
var build_mode := false
var build_tool := "floor"
var build_kind := "wood"
var house_node: Node3D
var grid_node: Node3D

func _ready() -> void:
	layouts = _load_layouts()
	if not layouts.has(Save.layout()):
		_open_layout_menu(true)
		return
	_start_world()

func _start_world() -> void:
	plan = layouts[Save.layout()].duplicate(true)
	# A house the adult edited in build mode wins over the plan in the file.
	var saved := Save.house_plan()
	if not saved.is_empty():
		plan.merge(saved, true)
	_apply_plan()
	_build_light()
	_build_ground()
	_build_house()
	_build_grid()
	_build_lawn()
	_build_player()
	_build_camera()
	_build_hud()
	_load_saved_props()
	_restore_lawn()
	_restore_floor()
	_run_first_day()
	_refresh_chores()

# --- layouts -------------------------------------------------------------

## The house plans and plots live in one file, data/house.json.
func _load_layouts() -> Dictionary:
	if not FileAccess.file_exists(LAYOUTS_PATH):
		push_error("Chore World: missing " + LAYOUTS_PATH)
		return {}
	var f := FileAccess.open(LAYOUTS_PATH, FileAccess.READ)
	if f == null:
		push_error("Chore World: cannot read " + LAYOUTS_PATH)
		return {}
	var parsed: Variant = JSON.parse_string(f.get_as_text())
	f.close()
	if typeof(parsed) != TYPE_DICTIONARY:
		push_error("Chore World: bad JSON in " + LAYOUTS_PATH)
		return {}
	var found: Variant = parsed.get("layouts", {})
	if typeof(found) != TYPE_DICTIONARY:
		return {}
	return found

## Read the numbers of the chosen layout into the vars the game uses.
func _apply_plan() -> void:
	house_cols = int(plan.get("cols", 5))
	house_rows = int(plan.get("rows", 3))
	half_w = house_cols * TILE_W * 0.5
	half_d = house_rows * TILE_D * 0.5
	house_z = float(plan.get("house_z", -25.0))
	wall_height = float(plan.get("wall_height", 3.2))
	door_x = float(plan.get("door_x", 0.0))
	yard_cells = int(plan.get("yard_cells", 9))
	var lawn: Dictionary = plan.get("lawn", {})
	lawn_x = float(lawn.get("x", -12.0))
	lawn_z = float(lawn.get("z", -8.0))
	lawn_cols = int(lawn.get("cols", 6))
	lawn_rows = int(lawn.get("rows", 4))
	lawn_cell = float(lawn.get("cell", 4.0))
	var b: Array = plan.get("player_bounds", [-21.0, -27.3, 21.0, 21.0])
	if b.size() >= 4:
		player_min = Vector2(float(b[0]), float(b[1]))
		player_max = Vector2(float(b[2]), float(b[3]))

func _color_from(v: Variant, fallback: Color) -> Color:
	if typeof(v) == TYPE_ARRAY and (v as Array).size() >= 3:
		return Color(float(v[0]), float(v[1]), float(v[2]))
	return fallback

## The home picker. It covers the screen until a home is chosen.
func _open_layout_menu(first_start: bool) -> void:
	if layout_menu == null:
		var layer := CanvasLayer.new()
		layer.layer = 10
		add_child(layer)
		layout_menu = preload("res://scripts/layout_menu.gd").new()
		layer.add_child(layout_menu)
		layout_menu.layout_picked.connect(_on_layout_picked)
		layout_menu.closed.connect(_on_layout_menu_closed)
	if hud != null and hud.joystick != null:
		hud.joystick.value = Vector2.ZERO
	layout_menu.open(layouts, Save.layout(), first_start)

func _on_home_pressed() -> void:
	Sfx.play("tap")
	_open_layout_menu(false)

func _on_layout_menu_closed() -> void:
	if layout_menu != null:
		layout_menu.visible = false

func _on_layout_picked(id: String) -> void:
	Save.start_new_home(id)
	call_deferred("_reload_world")

func _reload_world() -> void:
	get_tree().reload_current_scene()

# --- scene ---------------------------------------------------------------

func _build_light() -> void:
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color(0.53, 0.78, 0.93)
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.78, 0.85, 0.95)
	env.ambient_light_energy = 1.0
	var world := WorldEnvironment.new()
	world.environment = env
	add_child(world)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-58.0, -42.0, 0.0)
	sun.light_color = Color(1.0, 0.97, 0.9)
	sun.light_energy = 1.2
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 70.0
	add_child(sun)

func _build_ground() -> void:
	var ground := MeshInstance3D.new()
	var plane := PlaneMesh.new()
	# Very large, so its far edge never shows on screen.
	plane.size = Vector2(4000, 4000)
	ground.mesh = plane
	ground.material_override = _material(Color(0.45, 0.72, 0.4))
	add_child(ground)

	var body := StaticBody3D.new()
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3(300, 1, 300)
	shape.shape = box
	shape.position.y = -0.5
	body.add_child(shape)
	add_child(body)

func _build_house() -> void:
	if house_node != null:
		house_node.queue_free()
		house_node = null
	window_meshes.clear()
	floor_tiles.clear()
	floor_clean.clear()
	var house := Node3D.new()
	house_node = house
	house.position = Vector3(0, 0, house_z)
	add_child(house)
	var wall := _color_from(plan.get("wall", []), Color(0.95, 0.9, 0.78))
	var roof_col := _color_from(plan.get("roof", []), Color(0.6, 0.3, 0.28))
	var front_wall_z := half_d + 0.15
	var outer_half_w := half_w + 0.3
	var outer_half_d := half_d + 0.3

	# Floor tiles inside: a checker per floor kind. They start dirty and turn
	# clean when mopped.
	var floor_data: Variant = plan.get("floor", "wood")
	for fx in house_cols:
		for fz in house_rows:
			var kind := str(floor_data)
			if typeof(floor_data) == TYPE_ARRAY:
				var kinds: Array = floor_data
				var index := fz * house_cols + fx
				kind = str(kinds[index]) if index < kinds.size() else "wood"
			var pair: Array = FLOOR_KINDS.get(kind, FLOOR_KINDS["wood"])
			var fcol: Color = pair[(fx + fz) % 2]
			var tile := _mesh_part(house, "box", Vector3(TILE_W, 0.06, TILE_D), Vector3(-half_w + (fx + 0.5) * TILE_W, 0.03, -half_d + (fz + 0.5) * TILE_D), fcol)
			floor_tiles[Vector2i(fx, fz)] = tile
			floor_clean[Vector2i(fx, fz)] = fcol

	# Back and side walls stay up all the time.
	_solid_wall(house, Vector3(outer_half_w * 2.0, wall_height, 0.3), Vector3(0, wall_height * 0.5, -front_wall_z), wall)
	_solid_wall(house, Vector3(0.3, wall_height, outer_half_d * 2.0), Vector3(-half_w - 0.15, wall_height * 0.5, 0), wall)
	_solid_wall(house, Vector3(0.3, wall_height, outer_half_d * 2.0), Vector3(half_w + 0.15, wall_height * 0.5, 0), wall)

	# Inner walls between rooms. A missing wall is an open way through.
	for e in plan.get("inner_walls_v", []):
		var iv := int(e[0])
		var jv := int(e[1])
		_solid_wall(house, Vector3(0.3, wall_height, TILE_D), Vector3(-half_w + iv * TILE_W, wall_height * 0.5, -half_d + (jv + 0.5) * TILE_D), wall)
	for e in plan.get("inner_walls_h", []):
		var ih := int(e[0])
		var jh := int(e[1])
		_solid_wall(house, Vector3(TILE_W, wall_height, 0.3), Vector3(-half_w + (ih + 0.5) * TILE_W, wall_height * 0.5, -half_d + jh * TILE_D), wall)

	# The front of the house hides while the child is inside (cutaway), so the
	# camera in front and above can always see the child in the room.
	house_front = Node3D.new()
	house.add_child(house_front)
	var gap_l := door_x - 0.9
	var gap_r := door_x + 0.9
	if gap_l > -outer_half_w + 0.05:
		var lw := gap_l + outer_half_w
		_solid_wall(house_front, Vector3(lw, wall_height, 0.3), Vector3(-outer_half_w + lw * 0.5, wall_height * 0.5, front_wall_z), wall)
	if outer_half_w - gap_r > 0.05:
		var rw := outer_half_w - gap_r
		_solid_wall(house_front, Vector3(rw, wall_height, 0.3), Vector3(gap_r + rw * 0.5, wall_height * 0.5, front_wall_z), wall)
	var lintel_h := wall_height - 2.3
	if lintel_h > 0.05:
		_mesh_part(house_front, "box", Vector3(1.8, lintel_h, 0.3), Vector3(door_x, 2.3 + lintel_h * 0.5, front_wall_z), wall)
	for wx in plan.get("windows", [-4.2, 4.2]):
		var win := _mesh_part(house_front, "box", Vector3(1.8, 1.2, 0.12), Vector3(float(wx), 1.7, front_wall_z + 0.17), WINDOW_DIRTY)
		window_meshes.append(win)

	# The door. It swings inward from a hinge on its left side.
	door_pivot = Node3D.new()
	door_pivot.position = Vector3(door_x - 0.9, 0, front_wall_z)
	house_front.add_child(door_pivot)
	_mesh_part(door_pivot, "box", Vector3(1.8, 2.3, 0.14), Vector3(0.9, 1.15, 0), Color(0.45, 0.3, 0.2))
	_mesh_part(door_pivot, "sphere", Vector3(0.09, 0.09, 0.09), Vector3(1.5, 1.1, 0.12), Color(0.96, 0.82, 0.35))

	door_body = StaticBody3D.new()
	door_body.position = Vector3(door_x, 1.15, front_wall_z)
	var door_shape := CollisionShape3D.new()
	var door_box := BoxShape3D.new()
	door_box.size = Vector3(1.8, 2.3, 0.2)
	door_shape.shape = door_box
	door_body.add_child(door_shape)
	house_front.add_child(door_body)

	# Roof hides with the front.
	house_roof = Node3D.new()
	house.add_child(house_roof)
	_mesh_part(house_roof, "box", Vector3(outer_half_w * 2.0 + 1.0, 0.5, outer_half_d * 2.0 + 1.0), Vector3(0, wall_height + 0.25, 0), roof_col)
	if bool(plan.get("roof_garden", false)):
		_build_roof_garden(house_roof, outer_half_w, outer_half_d)

## Thin lines on the floor, one per cell edge. They show only in build mode.
func _build_grid() -> void:
	if grid_node != null:
		grid_node.queue_free()
		grid_node = null
	grid_node = Node3D.new()
	grid_node.visible = build_mode
	add_child(grid_node)
	var line := Color(0.22, 0.2, 0.24)
	var y := 0.1
	var w := half_w * 2.0 + 0.6
	var d := half_d * 2.0 + 0.6
	for i in house_cols + 1:
		_mesh_part(grid_node, "box", Vector3(0.06, 0.02, d), Vector3(-half_w + i * TILE_W, y, house_z), line)
	for j in house_rows + 1:
		_mesh_part(grid_node, "box", Vector3(w, 0.02, 0.06), Vector3(0, y, house_z - half_d + j * TILE_D), line)


## A green roof with a rail and a few plants, for the apartment.
func _build_roof_garden(parent: Node3D, outer_half_w: float, outer_half_d: float) -> void:
	var top := wall_height + 0.5
	var gw := outer_half_w * 2.0 - 1.6
	var gd := outer_half_d * 2.0 - 1.6
	_mesh_part(parent, "box", Vector3(gw, 0.16, gd), Vector3(0, top + 0.08, 0), Color(0.36, 0.62, 0.3))
	var rail := Color(0.9, 0.9, 0.88)
	_mesh_part(parent, "box", Vector3(gw + 0.3, 0.12, 0.12), Vector3(0, top + 0.85, gd * 0.5 + 0.2), rail)
	_mesh_part(parent, "box", Vector3(gw + 0.3, 0.12, 0.12), Vector3(0, top + 0.85, -gd * 0.5 - 0.2), rail)
	_mesh_part(parent, "box", Vector3(0.12, 0.12, gd + 0.3), Vector3(gw * 0.5 + 0.2, top + 0.85, 0), rail)
	_mesh_part(parent, "box", Vector3(0.12, 0.12, gd + 0.3), Vector3(-gw * 0.5 - 0.2, top + 0.85, 0), rail)
	var posts := [Vector2(-gw * 0.5, gd * 0.5), Vector2(gw * 0.5, gd * 0.5), Vector2(gw * 0.5, -gd * 0.5), Vector2(-gw * 0.5, -gd * 0.5), Vector2(0, -gd * 0.5), Vector2(0, gd * 0.5)]
	for p in posts:
		_mesh_part(parent, "box", Vector3(0.1, 0.95, 0.1), Vector3(p.x, top + 0.55, p.y), rail)
	var bushes := [Vector2(-3.2, -1.4), Vector2(3.0, 1.3), Vector2(-0.8, 1.5), Vector2(1.6, -1.5)]
	for p in bushes:
		_mesh_part(parent, "sphere", Vector3(0.55, 0.5, 0.55), Vector3(p.x, top + 0.45, p.y), Color(0.25, 0.55, 0.26))
	var blooms := [Vector2(-2.0, -1.6), Vector2(0.4, 1.7), Vector2(3.6, -0.4), Vector2(-3.8, 0.6)]
	for p in blooms:
		_mesh_part(parent, "sphere", Vector3(0.26, 0.24, 0.26), Vector3(p.x, top + 0.35, p.y), Color(0.92, 0.5, 0.62))

## A wall with a matching block box.
func _solid_wall(parent: Node3D, size: Vector3, pos: Vector3, color: Color) -> MeshInstance3D:
	var mi := _mesh_part(parent, "box", size, pos, color)
	var body := StaticBody3D.new()
	body.position = pos
	var cs := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = size
	cs.shape = box
	body.add_child(cs)
	parent.add_child(body)
	return mi

func _build_lawn() -> void:
	for cx in lawn_cols:
		for cz in lawn_rows:
			var centre := Vector3(lawn_x + (cx + 0.5) * lawn_cell, 0.02, lawn_z + (cz + 0.5) * lawn_cell)
			var tile := MeshInstance3D.new()
			var plane := PlaneMesh.new()
			plane.size = Vector2(lawn_cell, lawn_cell)
			tile.mesh = plane
			tile.position = centre
			tile.material_override = _material(Color(0.36, 0.66, 0.28))
			add_child(tile)
			lawn_tiles[Vector2i(cx, cz)] = tile

			var tufts: Array[Node3D] = []
			for i in 3:
				var tuft := MeshInstance3D.new()
				var box := BoxMesh.new()
				box.size = Vector3(0.18, 0.28, 0.18)
				tuft.mesh = box
				tuft.material_override = _material(Color(0.28, 0.55, 0.22))
				tuft.position = centre + Vector3(randf_range(-1.5, 1.5), 0.14, randf_range(-1.5, 1.5))
				add_child(tuft)
				tufts.append(tuft)
			lawn_tufts[Vector2i(cx, cz)] = tufts

func _build_player() -> void:
	player = preload("res://scripts/player.gd").new()
	player.position = Vector3(0, 0.1, 4)
	player.min_x = player_min.x
	player.min_z = player_min.y
	player.max_x = player_max.x
	player.max_z = player_max.y
	add_child(player)

func _build_camera() -> void:
	camera = Camera3D.new()
	camera.fov = 46.0
	camera.far = 120.0
	add_child(camera)
	camera.position = player.position + cam_offset
	camera.look_at(player.position + Vector3(0, 1, 0))

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	hud = preload("res://scripts/hud.gd").new()
	layer.add_child(hud)
	hud.build(CATALOGUE)
	hud.prop_picked.connect(_on_prop_picked)
	hud.mow_pressed.connect(_on_mow_pressed)
	hud.windows_pressed.connect(_on_windows_pressed)
	hud.mop_pressed.connect(_on_mop_pressed)
	hud.zoom_pressed.connect(_on_zoom_pressed)
	hud.delete_pressed.connect(_on_delete_pressed)
	hud.turn_pressed.connect(_on_turn_pressed)
	hud.home_pressed.connect(_on_home_pressed)
	hud.build_pressed.connect(_on_build_pressed)
	hud.build_done_pressed.connect(_exit_build)
	hud.build_tool_pressed.connect(_on_build_tool)
	hud.build_kind_pressed.connect(_on_build_kind)
	hud.set_points(Save.points())
	hud.set_hint("Pick a thing. Tap the yard.")

# --- props ---------------------------------------------------------------

func _material(color: Color) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = 0.9
	return mat

func _flat_material(color: Color) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	return mat

func _ghost_material(color: Color) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(color.r, color.g, color.b, 0.55)
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	return mat

func _mesh_part(parent: Node3D, shape: String, size: Vector3, pos: Vector3, color: Color) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.mesh = _mesh(shape, size)
	mi.position = pos
	mi.material_override = _material(color)
	parent.add_child(mi)
	return mi

func _mesh(shape: String, size: Vector3) -> Mesh:
	match shape:
		"box":
			var b := BoxMesh.new()
			b.size = size
			return b
		"cyl":
			var c := CylinderMesh.new()
			c.top_radius = size.x
			c.bottom_radius = size.x
			c.height = size.y
			return c
		"cone":
			var k := CylinderMesh.new()
			k.top_radius = 0.0
			k.bottom_radius = size.x
			k.height = size.y
			k.radial_segments = 14
			return k
		"sphere":
			var s := SphereMesh.new()
			s.radius = size.x
			s.height = size.x * 2.0
			return s
	var fallback := BoxMesh.new()
	fallback.size = size
	return fallback

func _entry(id: String) -> Dictionary:
	for item in CATALOGUE:
		if str(item["id"]) == id:
			return item
	return {}

func _make_prop(id: String, ghost := false, tint := Color.WHITE, rot_deg := 0) -> Node3D:
	var root := Node3D.new()
	var entry := _entry(id)
	if entry.is_empty():
		return root
	for part in entry["parts"]:
		var mi := MeshInstance3D.new()
		mi.mesh = _mesh(str(part["shape"]), part["size"])
		mi.position = part["pos"]
		if ghost:
			mi.material_override = _ghost_material(tint)
		else:
			mi.material_override = _material(part["color"])
		root.add_child(mi)
	# Solid props get a block box. The box turns with the prop.
	if not ghost and BLOCK.has(id):
		var bsize: Vector3 = BLOCK[id]
		if int(rot_deg) % 180 == 90:
			bsize = Vector3(bsize.z, bsize.y, bsize.x)
		var body := StaticBody3D.new()
		body.set_meta("prop_id", id)
		var cs := CollisionShape3D.new()
		var box := BoxShape3D.new()
		box.size = bsize
		cs.shape = box
		cs.position.y = bsize.y * 0.5
		body.add_child(cs)
		root.add_child(body)
	return root

func _place_prop(id: String, cell: Vector2i, rot_deg := 0) -> void:
	var prop := _make_prop(id, false, Color.WHITE, rot_deg)
	prop.position = Vector3(cell.x * CELL, 0.0, cell.y * CELL)
	prop.rotation_degrees.y = rot_deg
	add_child(prop)
	occupied[cell] = true
	prop_nodes[cell] = prop

func _remove_prop(cell: Vector2i) -> void:
	var prop: Node = prop_nodes.get(cell)
	if prop != null:
		prop.queue_free()
	prop_nodes.erase(cell)
	occupied.erase(cell)
	Save.remove_prop(cell)

func _load_saved_props() -> void:
	for p in Save.world["props"]:
		var id := str(p.get("id", ""))
		var cell := Vector2i(int(p.get("x", 0)), int(p.get("z", 0)))
		if id != "" and _entry(id).size() > 0:
			_place_prop(id, cell, int(p.get("rot", 0)))

func _on_prop_picked(id: String) -> void:
	Sfx.play("tap")
	if id != "" and deleting:
		deleting = false
		hud.set_deleting(false)
	if ghost != null:
		ghost.queue_free()
		ghost = null
	selected_id = id
	rot_step = 0
	hud.set_turn_visible(id != "")
	if id == "":
		hud.set_hint("Pick a thing. Tap the yard.")
		return
	ghost = _make_prop(id, true, Color(0.3, 0.9, 0.35))
	ghost.visible = false
	add_child(ghost)
	var entry := _entry(id)
	var cost := int(entry.get("cost", 0))
	if cost > 0 and Save.points() < cost:
		hud.set_hint("You need %d points for a %s." % [cost, str(entry.get("label", id)).to_lower()])
	elif cost > 0:
		hud.set_hint("A %s costs %d points. Tap the yard." % [str(entry.get("label", id)).to_lower(), cost])
	else:
		hud.set_hint("Tap the yard to place it. Use Turn to spin it.")

func _on_turn_pressed() -> void:
	if selected_id == "":
		return
	rot_step = (rot_step + 1) % 4
	if ghost != null:
		ghost.rotation_degrees.y = rot_step * 90.0
	Sfx.play("tap")

func _on_delete_pressed() -> void:
	Sfx.play("tap")
	deleting = not deleting
	if deleting:
		selected_id = ""
		hud.set_turn_visible(false)
		if ghost != null:
			ghost.queue_free()
			ghost = null
		hud.set_deleting(true)
		hud.set_hint("Tap a thing to remove it.")
	else:
		hud.set_deleting(false)
		hud.set_hint("Pick a thing. Tap the yard.")

func _cell_of(point: Vector3) -> Vector2i:
	return Vector2i(roundi(point.x / CELL), roundi(point.z / CELL))

## True when a point is inside the house and its walls.
func _in_house(x: float, z: float) -> bool:
	return absf(x) <= half_w + 0.45 and z >= house_z - half_d - 0.45 and z <= house_z + half_d + 0.45

func _cell_valid(cell: Vector2i) -> bool:
	if absi(cell.x) > yard_cells or absi(cell.y) > yard_cells:
		return false
	if occupied.has(cell):
		return false
	# No props inside the house, or on the plot of another home.
	if _in_house(cell.x * CELL, cell.y * CELL):
		return false
	# Never put a prop where the child stands, or the child would be stuck.
	if _cell_of(player.global_position) == cell:
		return false
	return _can_afford(selected_id)

## Things with a cost need enough points before the child places them.
func _can_afford(id: String) -> bool:
	var cost := int(_entry(id).get("cost", 0))
	return cost <= 0 or Save.points() >= cost

func _ground_point(screen: Vector2) -> Vector3:
	var from := camera.project_ray_origin(screen)
	var dir := camera.project_ray_normal(screen)
	if absf(dir.y) < 0.0001:
		return Vector3.ZERO
	var t := -from.y / dir.y
	return from + dir * t

func _update_ghost(screen: Vector2) -> void:
	if ghost == null:
		return
	var cell := _cell_of(_ground_point(screen))
	ghost.visible = true
	ghost.position = Vector3(cell.x * CELL, 0.0, cell.y * CELL)
	var tint := Color(0.3, 0.9, 0.35) if _cell_valid(cell) else Color(0.95, 0.25, 0.2)
	for child in ghost.get_children():
		var mi := child as MeshInstance3D
		if mi != null:
			mi.material_override = _ghost_material(tint)

func _unhandled_input(event: InputEvent) -> void:
	if player == null or camera == null:
		return
	if build_mode:
		if event is InputEventMouseButton:
			var bb := event as InputEventMouseButton
			if bb.pressed and bb.button_index == MOUSE_BUTTON_LEFT:
				_build_tap(bb.position)
		return
	if deleting:
		if event is InputEventMouseButton:
			var db := event as InputEventMouseButton
			if db.pressed and db.button_index == MOUSE_BUTTON_LEFT:
				var dcell := _tapped_cell(db.position)
				if prop_nodes.has(dcell):
					_remove_prop(dcell)
					Sfx.play("remove")
					hud.set_hint("Removed. Tap Done when you finish.")
		return
	if selected_id != "":
		if event is InputEventMouseMotion:
			_update_ghost((event as InputEventMouseMotion).position)
		elif event is InputEventMouseButton:
			var mb := event as InputEventMouseButton
			if mb.pressed and mb.button_index == MOUSE_BUTTON_LEFT:
				var cell := _cell_of(_ground_point(mb.position))
				if _cell_valid(cell):
					var rot_deg := rot_step * 90
					var cost := int(_entry(selected_id).get("cost", 0))
					_place_prop(selected_id, cell, rot_deg)
					Save.add_prop(selected_id, cell, rot_deg)
					if cost > 0 and Save.spend(cost, "buy a %s" % selected_id):
						hud.set_points(Save.points())
					hud.set_hint("Placed. Tap again for more.")
					Sfx.play("place")
					# Hide the ghost until the finger moves again, so it does not
					# sit on top of the thing that was just placed.
					if ghost != null:
						ghost.visible = false
				else:
					_update_ghost(mb.position)
					if not _can_afford(selected_id):
						var entry := _entry(selected_id)
						hud.set_hint("You need %d points for a %s." % [int(entry.get("cost", 0)), str(entry.get("label", selected_id)).to_lower()])
		return
	# No card chosen and Remove is off: a tap on the world uses a thing.
	if event is InputEventMouseButton:
		var tb := event as InputEventMouseButton
		if tb.pressed and tb.button_index == MOUSE_BUTTON_LEFT:
			_tap_world(tb.position)

## A straight line from the camera through the finger.
func _raycast(screen: Vector2) -> Dictionary:
	var from := camera.project_ray_origin(screen)
	var to := from + camera.project_ray_normal(screen) * 80.0
	var query := PhysicsRayQueryParameters3D.create(from, to)
	query.exclude = [player.get_rid()]
	return get_world_3d().direct_space_state.intersect_ray(query)

## The cell of the thing under the finger. A tall prop is hit on its upper
## part, so a ground point alone would pick the wrong cell.
func _tapped_cell(screen: Vector2) -> Vector2i:
	var hit := _raycast(screen)
	if not hit.is_empty():
		var collider: Object = hit["collider"]
		if collider.has_meta("prop_id"):
			var root: Node = collider.get_parent()
			for cell in prop_nodes:
				if prop_nodes[cell] == root:
					return cell
	return _cell_of(_ground_point(screen))

func _tap_world(screen: Vector2) -> void:
	var hit := _raycast(screen)
	if hit.is_empty():
		return
	var collider: Object = hit["collider"]
	if collider == door_body:
		_toggle_door()
	elif collider.has_meta("prop_id"):
		var id := str(collider.get_meta("prop_id"))
		var label := str(_entry(id).get("label", id))
		hud.set_hint("That is a %s." % label)
		Sfx.play("tap")

func _toggle_door() -> void:
	if door_open and inside:
		hud.set_hint("Walk out of the door.")
		return
	door_open = not door_open
	door_hint_on = false
	Sfx.play("door")
	var tween := create_tween()
	tween.tween_property(door_pivot, "rotation:y", deg_to_rad(95.0) if door_open else 0.0, 0.45)
	var shape := door_body.get_child(0) as CollisionShape3D
	if shape != null:
		shape.set_deferred("disabled", door_open)
	if door_open:
		hud.set_hint("Walk in. The door is open.")
	else:
		hud.set_hint("Pick a thing. Tap the yard.")

# --- build mode ----------------------------------------------------------

func _on_build_pressed() -> void:
	if build_mode:
		return
	Sfx.play("tap")
	build_mode = true
	mowing = false
	cleaning = false
	mopping = false
	deleting = false
	selected_id = ""
	player.set_mowing(false)
	player.set_mopping(false)
	player.input_vector = Vector2.ZERO
	if ghost != null:
		ghost.queue_free()
		ghost = null
	house_roof.visible = false
	house_front.visible = false
	if grid_node != null:
		grid_node.visible = true
	build_tool = "floor"
	build_kind = "wood"
	hud.set_build_mode(true)
	hud.set_build_tool(build_tool)
	hud.set_build_kind(build_kind)
	hud.set_hint("Tap a tile to change the floor.")
	_show_plan_floor()
	_fit_build_camera()

func _exit_build() -> void:
	if not build_mode:
		return
	build_mode = false
	house_roof.visible = not inside
	house_front.visible = not inside
	if grid_node != null:
		grid_node.visible = false
	hud.set_build_mode(false)
	_restore_floor()
	camera.projection = Camera3D.PROJECTION_PERSPECTIVE
	camera.position = player.global_position + cam_offset
	camera.look_at(player.global_position + Vector3(0, 1, 0))
	_refresh_chores()
	hud.set_hint("Pick a thing. Tap the yard.")
	Sfx.play("tap")

## Look straight down at the whole house. The view is flat (orthographic),
## so the walls do not lean over the floor near the screen edges.
func _fit_build_camera() -> void:
	var view := get_viewport().get_visible_rect().size
	var aspect := view.x / maxf(view.y, 1.0)
	var need_w := (half_w + 1.5) * 2.0
	var need_d := (half_d + 1.5) * 2.0
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.size = maxf(need_d, need_w / maxf(aspect, 0.1))
	camera.position = Vector3(0.0, 30.0, house_z)
	camera.look_at(Vector3(0.0, 0.0, house_z), Vector3(0.0, 0.0, -1.0))

func _on_build_tool(tool: String) -> void:
	build_tool = tool
	hud.set_build_tool(tool)
	Sfx.play("tap")
	if tool == "floor":
		hud.set_hint("Tap a tile to change the floor.")
	else:
		hud.set_hint("Tap a wall line to take it down or put it up.")

func _on_build_kind(kind: String) -> void:
	build_kind = kind
	build_tool = "floor"
	hud.set_build_tool(build_tool)
	hud.set_build_kind(kind)
	Sfx.play("tap")
	hud.set_hint("Tap a tile to make it %s." % kind)

## A tap in build mode. The cell comes from the ground point under the finger.
func _build_tap(screen: Vector2) -> void:
	var p := _ground_point(screen)
	var fx := int(floor((p.x + half_w) / TILE_W))
	var fz := int(floor((p.z - house_z + half_d) / TILE_D))
	if fx < 0 or fx >= house_cols or fz < 0 or fz >= house_rows:
		hud.set_hint("Tap inside the house.")
		return
	if build_tool == "floor":
		_set_floor_kind(fx, fz, build_kind)
	else:
		_tap_edge(fx, fz, p)

## The floor of one cell. The plan is saved after every change.
func _set_floor_kind(fx: int, fz: int, kind: String) -> void:
	var kinds := _floor_list()
	var index := fz * house_cols + fx
	if index < 0 or index >= kinds.size():
		return
	if str(kinds[index]) == kind:
		return
	kinds[index] = kind
	plan["floor"] = kinds
	_rebuild_house()
	Save.set_house_plan(plan)
	Sfx.play("place")
	hud.set_hint("%s floor. Tap more tiles." % kind.capitalize())

## The floor as one list of cols x rows kinds, front row by front row.
func _floor_list() -> Array:
	var data: Variant = plan.get("floor", "wood")
	var out: Array = []
	var total := house_cols * house_rows
	if typeof(data) == TYPE_ARRAY:
		var src: Array = data
		for i in total:
			out.append(str(src[i]) if i < src.size() else "wood")
	else:
		for i in total:
			out.append(str(data))
	return out

## A tap in wall mode hits the nearest edge of the cell.
func _tap_edge(fx: int, fz: int, p: Vector3) -> void:
	var lx := (p.x + half_w) - fx * TILE_W
	var lz := (p.z - house_z + half_d) - fz * TILE_D
	var d_l := absf(lx)
	var d_r := absf(TILE_W - lx)
	var d_b := absf(lz)
	var d_f := absf(TILE_D - lz)
	var best := minf(minf(d_l, d_r), minf(d_b, d_f))
	if best == d_l:
		_toggle_wall("inner_walls_v", fx, fz)
	elif best == d_r:
		_toggle_wall("inner_walls_v", fx + 1, fz)
	elif best == d_b:
		_toggle_wall("inner_walls_h", fx, fz)
	else:
		_toggle_wall("inner_walls_h", fx, fz + 1)

## A wall on one edge: none -> wall, wall -> none. The outer walls stay.
func _toggle_wall(key: String, i: int, j: int) -> void:
	if key == "inner_walls_v" and (i <= 0 or i >= house_cols):
		hud.set_hint("The outer wall stays.")
		return
	if key == "inner_walls_h" and (j <= 0 or j >= house_rows):
		hud.set_hint("The outer wall stays.")
		return
	var list: Array = plan.get(key, []) if typeof(plan.get(key, [])) == TYPE_ARRAY else []
	for index in list.size():
		var e: Variant = list[index]
		if typeof(e) == TYPE_ARRAY and (e as Array).size() >= 2 and int(e[0]) == i and int(e[1]) == j:
			list.remove_at(index)
			plan[key] = list
			_rebuild_house()
			Save.set_house_plan(plan)
			Sfx.play("remove")
			hud.set_hint("Wall down. Tap the line to put it back.")
			return
	list.append([i, j])
	plan[key] = list
	_rebuild_house()
	Save.set_house_plan(plan)
	Sfx.play("place")
	hud.set_hint("Wall up. Tap the line to take it down.")

## Build the house again from the plan after an edit.
func _rebuild_house() -> void:
	_build_house()
	_build_grid()
	if build_mode:
		house_roof.visible = false
		house_front.visible = false
		_show_plan_floor()
	else:
		var pp := player.global_position
		inside = pp.z < house_z + half_d - 0.05 and absf(pp.x) < half_w + 0.2
		house_roof.visible = not inside
		house_front.visible = not inside
		_restore_floor()

# --- chores --------------------------------------------------------------

func _refresh_chores() -> void:
	if Save.chore_state(MOW_CHORE) == "paid":
		hud.set_mow_done()
	else:
		hud.set_mow_ready()
	if mowing:
		hud.set_mowing(float(_mown_count()) / float(_lawn_total()))
		hud.set_hint("Walk on the grass to cut it.")
	if Save.chore_state(WINDOWS_CHORE) == "paid":
		_clean_windows()
		hud.set_windows_done()
	else:
		hud.set_windows_ready()
	if cleaning:
		hud.set_windows_busy()
		hud.set_hint("Walk to the windows.")
	if Save.chore_state(MOP_CHORE) == "paid":
		_clean_floor()
		hud.set_mop_done()
	else:
		hud.set_mop_ready()
	if mopping:
		hud.set_mopping(float(_mopped_count()) / float(maxi(floor_tiles.size(), 1)))
		hud.set_hint("Walk on the dirty tiles to mop them." if inside else "Go inside the house. Mop the floor.")

func _lawn_total() -> int:
	return maxi(lawn_cols * lawn_rows, 1)

func _mown_count() -> int:
	var count := 0
	for cx in lawn_cols:
		for cz in lawn_rows:
			if Save.is_mown(Vector2i(cx, cz)):
				count += 1
	return count

func _restore_lawn() -> void:
	for cx in lawn_cols:
		for cz in lawn_rows:
			var cell := Vector2i(cx, cz)
			if Save.is_mown(cell):
				_cut_tile(cell)

func _cut_tile(cell: Vector2i) -> void:
	var tile: MeshInstance3D = lawn_tiles.get(cell)
	if tile != null:
		tile.material_override = _material(Color(0.55, 0.78, 0.36))
	for tuft in lawn_tufts.get(cell, []):
		tuft.visible = false

func _on_mow_pressed() -> void:
	if Save.chore_state(MOW_CHORE) == "paid" or mowing:
		return
	Sfx.play("tap")
	if mopping:
		mopping = false
		player.set_mopping(false)
		hud.set_mop_ready()
	mowing = true
	player.set_mowing(true)
	hud.set_hint("Walk on the grass to cut it.")

func _on_mop_pressed() -> void:
	if Save.chore_state(MOP_CHORE) == "paid" or mopping:
		return
	Sfx.play("tap")
	if mowing:
		mowing = false
		player.set_mowing(false)
		hud.set_mow_ready()
	mopping = true
	player.set_mopping(true)
	hud.set_mopping(float(_mopped_count()) / float(maxi(floor_tiles.size(), 1)))
	hud.set_hint("Walk on the dirty tiles to mop them." if inside else "Go inside the house. Mop the floor.")

func _on_windows_pressed() -> void:
	if Save.chore_state(WINDOWS_CHORE) == "paid" or cleaning:
		return
	Sfx.play("tap")
	cleaning = true
	hud.set_windows_busy()
	hud.set_hint("Walk to the windows.")

func _clean_windows() -> void:
	for win in window_meshes:
		win.material_override = _material(WINDOW_CLEAN)

func _finish_windows() -> void:
	cleaning = false
	Save.set_chore_state(WINDOWS_CHORE, "paid")
	Save.earn(WINDOWS_POINTS, "clean the windows")
	_clean_windows()
	hud.set_windows_done()
	hud.set_points(Save.points())
	hud.popup("+%d" % WINDOWS_POINTS)
	hud.set_hint("The windows shine!")
	Sfx.play("points")

## The floor tile under a point. Null-free: out of range returns a cell that
## the tile functions reject.
func _floor_cell_at(p: Vector3) -> Vector2i:
	var fx := int(floor((p.x + half_w) / TILE_W))
	var fz := int(floor((p.z - house_z + half_d) / TILE_D))
	return Vector2i(fx, fz)

func _floor_cell_valid(cell: Vector2i) -> bool:
	return floor_tiles.has(cell)

func _paint_floor_tile(cell: Vector2i, clean: bool) -> void:
	var tile: MeshInstance3D = floor_tiles.get(cell)
	if tile == null:
		return
	var col: Color = floor_clean[cell]
	if not clean:
		col = FLOOR_DIRTY_LIGHT if (cell.x + cell.y) % 2 == 0 else FLOOR_DIRTY_DARK
	tile.material_override = _material(col)

func _restore_floor() -> void:
	for cell in floor_tiles:
		_paint_floor_tile(cell, Save.is_mopped(cell))

## In build mode the floor shows its chosen kind, not the dirty look, so the
## adult can see the change. The colour is flat, so the sun does not wash it out.
func _show_plan_floor() -> void:
	for cell in floor_tiles:
		var tile: MeshInstance3D = floor_tiles.get(cell)
		if tile != null:
			tile.material_override = _flat_material(floor_clean[cell])

func _clean_floor() -> void:
	for cell in floor_tiles:
		_paint_floor_tile(cell, true)

func _mopped_count() -> int:
	var count := 0
	for cell in floor_tiles:
		if Save.is_mopped(cell):
			count += 1
	return count

func _mop_cell(cell: Vector2i) -> bool:
	if not _floor_cell_valid(cell):
		return false
	if Save.is_mopped(cell):
		return false
	Save.set_mopped(cell)
	_paint_floor_tile(cell, true)
	hud.set_mopping(float(_mopped_count()) / float(maxi(floor_tiles.size(), 1)))
	return true

func _finish_mop() -> void:
	mopping = false
	player.set_mopping(false)
	Save.set_chore_state(MOP_CHORE, "paid")
	Save.earn(MOP_POINTS, "mop the floor")
	_clean_floor()
	hud.set_points(Save.points())
	hud.set_mop_done()
	hud.popup("+%d" % MOP_POINTS)
	hud.set_hint("The floor is clean!")
	Sfx.play("points")

func _on_zoom_pressed(step: float) -> void:
	cam_offset *= 1.0 + (0.12 * step)
	var flat := Vector2(cam_offset.x, cam_offset.z).length()
	flat = clampf(flat, 14.0, 30.0)
	cam_offset = Vector3(0.0, flat * 0.32, flat)

func _process(delta: float) -> void:
	if player == null or camera == null:
		return
	# In build mode the camera stays still and the child stands still.
	if build_mode:
		player.input_vector = Vector2.ZERO
		return
	# Camera follows the child, gently.
	var want := player.global_position + cam_offset
	camera.position = camera.position.lerp(want, clampf(8.0 * delta, 0.0, 1.0))
	_aim_camera()

	# Move the child from the thumb stick.
	player.input_vector = hud.joystick.value

	if mowing:
		var p := player.global_position
		var cx := int(floor((p.x - lawn_x) / lawn_cell))
		var cz := int(floor((p.z - lawn_z) / lawn_cell))
		# The mower cuts wide: the tile under the child and its four neighbours.
		var cut := false
		for step in [Vector2i(0, 0), Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
			cut = _mow_cell(Vector2i(cx, cz) + step) or cut
		if cut:
			Sfx.play("cut")
		if _mown_count() >= _lawn_total():
			_finish_mow()

	if cleaning:
		var p := player.global_position
		if p.z <= house_z + half_d + 2.15 and absf(p.x) <= half_w + 0.8:
			_finish_windows()

	# Only mop when the child is inside the room, so a tile cannot be mopped
	# through the shut door from outside.
	if mopping and inside:
		var fc := _floor_cell_at(player.global_position)
		# The mop spreads a little: the tile under the child and its neighbours.
		var mopped_now := false
		for step in [Vector2i(0, 0), Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
			mopped_now = _mop_cell(fc + step) or mopped_now
		if mopped_now:
			Sfx.play("mop")
		if _mopped_count() >= floor_tiles.size():
			_finish_mop()

	# Cutaway: hide the roof and the front wall while the child is inside.
	var pp := player.global_position
	var want_inside := pp.z < house_z + half_d - 0.05 and absf(pp.x) < half_w + 0.2
	if want_inside != inside:
		inside = want_inside
		house_front.visible = not inside
		house_roof.visible = not inside
		if inside:
			if mopping:
				hud.set_hint("Walk on the dirty tiles to mop them.")
			else:
				hud.set_hint("Walk out of the door to go back to the yard.")
		elif selected_id == "" and not deleting and not mowing and not cleaning and not mopping:
			hud.set_hint("Pick a thing. Tap the yard.")

	# Hint near a shut door.
	if not door_open and not inside and selected_id == "" and not deleting and not mowing and not cleaning and not mopping:
		var near := pp.z <= house_z + half_d + 3.15 and pp.z >= house_z + half_d + 0.4 and absf(pp.x - door_x) <= 3.0
		if near and not door_hint_on:
			door_hint_on = true
			hud.set_hint("Tap the door to open it.")
		elif not near and door_hint_on:
			door_hint_on = false
			hud.set_hint("Pick a thing. Tap the yard.")

## Turn the camera so the child sits in the middle of the free screen band.
## The top cards and the bottom bar then never cover him.
func _aim_camera() -> void:
	if hud == null or camera == null:
		return
	var view := get_viewport().get_visible_rect().size
	if view.y < 10.0:
		return
	var band: Vector2 = hud.free_band()
	var want_y: float = band.x + (band.y - band.x) * 0.45
	var head := player.global_position + Vector3(0, 1.0, 0)
	var dist := maxf(camera.global_position.distance_to(head), 4.0)
	var px_per_m := view.y / (2.0 * dist * tan(deg_to_rad(camera.fov) * 0.5))
	var aim_y := 1.0
	for i in 4:
		camera.look_at(player.global_position + Vector3(0, aim_y, 0))
		var sy := camera.unproject_position(head).y
		var off: float = sy - want_y
		if absf(off) < 3.0:
			break
		aim_y = clampf(aim_y - off / px_per_m, -8.0, 4.0)

func _mow_cell(cell: Vector2i) -> bool:
	if cell.x < 0 or cell.x >= lawn_cols or cell.y < 0 or cell.y >= lawn_rows:
		return false
	if Save.is_mown(cell):
		return false
	Save.set_mown(cell)
	_cut_tile(cell)
	hud.set_mowing(float(_mown_count()) / float(_lawn_total()))
	return true

func _finish_mow() -> void:
	mowing = false
	player.set_mowing(false)
	Save.set_chore_state(MOW_CHORE, "paid")
	Save.earn(MOW_POINTS, "mow the lawn")
	hud.set_points(Save.points())
	hud.set_mow_done()
	hud.popup("+%d" % MOW_POINTS)
	hud.set_hint("The lawn is done!")
	Sfx.play("points")

# --- first day -----------------------------------------------------------

func _run_first_day() -> void:
	if bool(Save.world.get("first_day", false)):
		return
# The first-day things come from the chosen layout.
	for item in plan.get("starter", []):
		var id := str(item.get("id", ""))
		var cell := Vector2i(int(item.get("x", 0)), int(item.get("z", 0)))
		if _entry(id).is_empty() or occupied.has(cell):
			continue
		if absi(cell.x) > yard_cells or absi(cell.y) > yard_cells:
			continue
		if _in_house(cell.x * CELL, cell.y * CELL):
			continue
		_place_prop(id, cell)
		Save.add_prop(id, cell)
	# The gift, with its own id in the log, so a sync can never duplicate it.
	if Save.wallet["log"].is_empty():
		Save.earn(FIRST_DAY_POINTS, "first day")
	Save.world["first_day"] = true
	Save.save_all()
	hud.set_points(Save.points())
