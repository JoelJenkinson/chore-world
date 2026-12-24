extends Node3D
## Phase 1 slice: one flat yard, a 20-prop build tool, one child, and mowing.
##
## Only what the slice needs. No accounts, no coins, no parent app.
## Save shape already has room for the wallet log (scripts/save.gd).

const CELL := 2.0
const YARD_CELLS := 9
const LAWN_ORIGIN := Vector2(-12.0, -8.0)
const LAWN_CELL := 4.0
const LAWN_SIZE := Vector2i(6, 4)
const MOW_POINTS := 10
const WINDOWS_POINTS := 10
const FIRST_DAY_POINTS := 30
const MOW_CHORE := "mow"
const WINDOWS_CHORE := "windows"
const WINDOW_DIRTY := Color(0.62, 0.55, 0.42)
const WINDOW_CLEAN := Color(0.55, 0.78, 0.93)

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
]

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
var deleting := false
var prop_nodes := {}
var window_meshes: Array[MeshInstance3D] = []
var cam_offset := Vector3(0.0, 6.7, 21.0)

func _ready() -> void:
	_build_light()
	_build_ground()
	_build_house()
	_build_lawn()
	_build_player()
	_build_camera()
	_build_hud()
	_load_saved_props()
	_restore_lawn()
	_run_first_day()
	_refresh_chores()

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
	var house := Node3D.new()
	house.position = Vector3(0, 0, -25)
	add_child(house)
	_mesh_part(house, "box", Vector3(12, 3.5, 6), Vector3(0, 1.75, 0), Color(0.95, 0.9, 0.78))
	_mesh_part(house, "box", Vector3(13, 0.6, 7), Vector3(0, 3.7, 0), Color(0.6, 0.3, 0.28))
	_mesh_part(house, "box", Vector3(1.6, 2.2, 0.2), Vector3(0, 1.1, 3.05), Color(0.45, 0.3, 0.2))
	for wx in [-4.2, 4.2]:
		var win := _mesh_part(house, "box", Vector3(1.8, 1.2, 0.1), Vector3(wx, 2.2, 3.05), WINDOW_DIRTY)
		window_meshes.append(win)

	var body := StaticBody3D.new()
	var shape := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = Vector3(12, 3.5, 6)
	shape.shape = box
	shape.position.y = 1.75
	body.add_child(shape)
	house.add_child(body)

func _build_lawn() -> void:
	for cx in LAWN_SIZE.x:
		for cz in LAWN_SIZE.y:
			var centre := Vector3(LAWN_ORIGIN.x + (cx + 0.5) * LAWN_CELL, 0.02, LAWN_ORIGIN.y + (cz + 0.5) * LAWN_CELL)
			var tile := MeshInstance3D.new()
			var plane := PlaneMesh.new()
			plane.size = Vector2(LAWN_CELL, LAWN_CELL)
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
	hud.zoom_pressed.connect(_on_zoom_pressed)
	hud.delete_pressed.connect(_on_delete_pressed)
	hud.set_points(Save.points())
	hud.set_hint("Pick a thing. Tap the yard.")

# --- props ---------------------------------------------------------------

func _material(color: Color) -> StandardMaterial3D:
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = 0.9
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

func _make_prop(id: String, ghost := false, tint := Color.WHITE) -> Node3D:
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
	return root

func _place_prop(id: String, cell: Vector2i) -> void:
	var prop := _make_prop(id)
	prop.position = Vector3(cell.x * CELL, 0.0, cell.y * CELL)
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
			_place_prop(id, cell)

func _on_prop_picked(id: String) -> void:
	Sfx.play("tap")
	if id != "" and deleting:
		deleting = false
		hud.set_deleting(false)
	if ghost != null:
		ghost.queue_free()
		ghost = null
	selected_id = id
	if id == "":
		hud.set_hint("Pick a thing. Tap the yard.")
		return
	ghost = _make_prop(id, true, Color(0.3, 0.9, 0.35))
	ghost.visible = false
	add_child(ghost)
	hud.set_hint("Tap the yard to place it.")

func _on_delete_pressed() -> void:
	Sfx.play("tap")
	deleting = not deleting
	if deleting:
		selected_id = ""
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

func _cell_valid(cell: Vector2i) -> bool:
	if absi(cell.x) > YARD_CELLS or absi(cell.y) > YARD_CELLS:
		return false
	return not occupied.has(cell)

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
	if deleting:
		if event is InputEventMouseButton:
			var db := event as InputEventMouseButton
			if db.pressed and db.button_index == MOUSE_BUTTON_LEFT:
				var dcell := _cell_of(_ground_point(db.position))
				if prop_nodes.has(dcell):
					_remove_prop(dcell)
					Sfx.play("remove")
					hud.set_hint("Removed. Tap Done when you finish.")
		return
	if selected_id == "":
		return
	if event is InputEventMouseMotion:
		_update_ghost((event as InputEventMouseMotion).position)
	elif event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if mb.pressed and mb.button_index == MOUSE_BUTTON_LEFT:
			var cell := _cell_of(_ground_point(mb.position))
			if _cell_valid(cell):
				_place_prop(selected_id, cell)
				Save.add_prop(selected_id, cell)
				hud.set_hint("Placed. Tap again for more.")
				Sfx.play("place")
				# Hide the ghost until the finger moves again, so it does not
				# sit on top of the thing that was just placed.
				if ghost != null:
					ghost.visible = false
			else:
				_update_ghost(mb.position)

# --- chores --------------------------------------------------------------

func _refresh_chores() -> void:
	if Save.chore_state(MOW_CHORE) == "paid":
		hud.set_mow_done()
	else:
		hud.set_mow_ready()
	if mowing:
		hud.set_mowing(float(_mown_count()) / 24.0)
		hud.set_hint("Walk on the grass to cut it.")
	if Save.chore_state(WINDOWS_CHORE) == "paid":
		_clean_windows()
		hud.set_windows_done()
	else:
		hud.set_windows_ready()
	if cleaning:
		hud.set_windows_busy()
		hud.set_hint("Walk to the windows.")

func _mown_count() -> int:
	var count := 0
	for cx in LAWN_SIZE.x:
		for cz in LAWN_SIZE.y:
			if Save.is_mown(Vector2i(cx, cz)):
				count += 1
	return count

func _restore_lawn() -> void:
	for cx in LAWN_SIZE.x:
		for cz in LAWN_SIZE.y:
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
	mowing = true
	player.set_mowing(true)
	hud.set_hint("Walk on the grass to cut it.")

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

func _on_zoom_pressed(step: float) -> void:
	cam_offset *= 1.0 + (0.12 * step)
	var flat := Vector2(cam_offset.x, cam_offset.z).length()
	flat = clampf(flat, 14.0, 30.0)
	cam_offset = Vector3(0.0, flat * 0.32, flat)

func _process(delta: float) -> void:
	# Camera follows the child, gently.
	var want := player.global_position + cam_offset
	camera.position = camera.position.lerp(want, clampf(8.0 * delta, 0.0, 1.0))
	_aim_camera()

	# Move the child from the thumb stick.
	player.input_vector = hud.joystick.value

	if mowing:
		var p := player.global_position
		var cx := int(floor((p.x - LAWN_ORIGIN.x) / LAWN_CELL))
		var cz := int(floor((p.z - LAWN_ORIGIN.y) / LAWN_CELL))
		# The mower cuts wide: the tile under the child and its four neighbours.
		var cut := false
		for step in [Vector2i(0, 0), Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
			cut = _mow_cell(Vector2i(cx, cz) + step) or cut
		if cut:
			Sfx.play("cut")
		if _mown_count() >= 24:
			_finish_mow()

	if cleaning:
		var p := player.global_position
		if p.z <= -20.0 and absf(p.x) <= 6.5:
			_finish_windows()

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
	if cell.x < 0 or cell.x >= LAWN_SIZE.x or cell.y < 0 or cell.y >= LAWN_SIZE.y:
		return false
	if Save.is_mown(cell):
		return false
	Save.set_mown(cell)
	_cut_tile(cell)
	hud.set_mowing(float(_mown_count()) / 24.0)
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
	var starter := [
		["tree", Vector2i(-8, -8)],
		["bush", Vector2i(-6, -5)],
		["flowers", Vector2i(8, -8)],
		["bench", Vector2i(-3, -9)],
		["table", Vector2i(3, -9)],
		["rock", Vector2i(9, 5)],
		["vegplot", Vector2i(-9, 3)],
		["ball", Vector2i(1, -3)],
	]
	for item in starter:
		var cell: Vector2i = item[1]
		if not occupied.has(cell):
			_place_prop(str(item[0]), cell)
			Save.add_prop(str(item[0]), cell)
	# The gift, with its own id in the log, so a sync can never duplicate it.
	if Save.wallet["log"].is_empty():
		Save.earn(FIRST_DAY_POINTS, "first day")
	Save.world["first_day"] = true
	Save.save_all()
	hud.set_points(Save.points())
