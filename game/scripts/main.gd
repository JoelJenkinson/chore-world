extends Node3D
## Phase 1 slice: one flat yard, a 20-prop build tool, one child, and mowing.
##
## Only what the slice needs. No accounts, no coins, no parent app.
## Save shape already has room for the wallet log (scripts/save.gd).

const CELL := 2.0
const MOW_POINTS := 10
const WINDOWS_POINTS := 10
const MOP_POINTS := 10
const YARD_POINTS := 10
const FIRST_DAY_POINTS := 30
const MOW_CHORE := "mow"
const WINDOWS_CHORE := "windows"
const MOP_CHORE := "mop"
const WATER_LAWN_CHORE := "water_lawn"
const RAKE_LEAVES_CHORE := "rake_leaves"
const WEED_BEDS_CHORE := "weed_beds"
const SWEEP_PATH_CHORE := "sweep_path"
const PICK_STICKS_CHORE := "pick_sticks"
const EDGE_LAWN_CHORE := "edge_lawn"
# Garden chores.
const PLANT_FLOWERS_CHORE := "plant_flowers"
const WATER_TREES_CHORE := "water_trees"
const COMPOST_PLANTS_CHORE := "compost_plants"
const PLANT_VEG_CHORE := "plant_veg"
const WATER_VEG_CHORE := "water_veg"
const COMPOST_VEG_CHORE := "compost_veg"
const HARVEST_VEG_CHORE := "harvest_veg"
const STORE_VEG_CHORE := "store_veg"
const SELL_VEG_CHORE := "sell_veg"
const PLANT_TREE_CHORE := "plant_tree"
const PRUNE_BUSHES_CHORE := "prune_bushes"
const HARVEST_FLOWERS_CHORE := "harvest_flowers"
# House chores.
const GUTTERS_CHORE := "clean_gutters"
const FIRE_CHORE := "put_out_fire"
const REPAIR_CHORE := "repair_house"
const TRASH_CHORE := "take_out_trash"
const DISHES_CHORE := "wash_dishes"
const SWEEP_FLOOR_CHORE := "sweep_floor"
const DUST_CHORE := "dust_furniture"
const MAKE_BED_CHORE := "make_bed"
const WINDOW_DIRTY := Color(0.62, 0.55, 0.42)
const WINDOW_CLEAN := Color(0.55, 0.78, 0.93)
const FLOOR_LIGHT := Color(0.86, 0.79, 0.66)
const FLOOR_DARK := Color(0.66, 0.57, 0.44)
const FLOOR_DIRTY_LIGHT := Color(0.5, 0.42, 0.3)
const FLOOR_DIRTY_DARK := Color(0.37, 0.3, 0.21)
const TILE_W := 2.28
const TILE_D := 1.8
const LAYOUTS_PATH := "res://data/house.json"

## Furniture and fixtures placed inside the house in build mode. Each item is
## one tile wide and one tile deep, so it fits the floor grid.
const FURNITURE := [
	{"id": "table", "label": "Table", "color": Color(0.7, 0.5, 0.3), "parts": [
		{"shape": "box", "size": Vector3(1.6, 0.8, 1.0), "pos": Vector3(0, 0.4, 0), "color": Color(0.7, 0.5, 0.3)}]},
	{"id": "chair", "label": "Chair", "color": Color(0.75, 0.55, 0.35), "parts": [
		{"shape": "box", "size": Vector3(0.9, 0.5, 0.9), "pos": Vector3(0, 0.25, 0), "color": Color(0.75, 0.55, 0.35)},
		{"shape": "box", "size": Vector3(0.9, 0.7, 0.14), "pos": Vector3(0, 0.85, -0.38), "color": Color(0.75, 0.55, 0.35)}]},
	{"id": "lamp", "label": "Lamp", "color": Color(0.98, 0.86, 0.45), "parts": [
		{"shape": "box", "size": Vector3(0.2, 1.6, 0.2), "pos": Vector3(0, 0.8, 0), "color": Color(0.35, 0.35, 0.4)},
		{"shape": "sphere", "size": Vector3(0.3, 0.3, 0.3), "pos": Vector3(0, 1.7, 0), "color": Color(0.98, 0.86, 0.45)}]},
	{"id": "rug", "label": "Rug", "color": Color(0.62, 0.72, 0.86), "parts": [
		{"shape": "box", "size": Vector3(1.7, 0.08, 1.4), "pos": Vector3(0, 0.04, 0), "color": Color(0.62, 0.72, 0.86)}]},
	{"id": "bed", "label": "Bed", "color": Color(0.85, 0.75, 0.6), "parts": [
		{"shape": "box", "size": Vector3(1.7, 0.45, 1.0), "pos": Vector3(0, 0.23, 0), "color": Color(0.85, 0.75, 0.6)},
		{"shape": "box", "size": Vector3(1.7, 0.25, 0.25), "pos": Vector3(0, 0.55, -0.38), "color": Color(0.7, 0.6, 0.85)}]},
	{"id": "couch", "label": "Couch", "color": Color(0.5, 0.4, 0.7), "parts": [
		{"shape": "box", "size": Vector3(1.7, 0.5, 0.9), "pos": Vector3(0, 0.25, 0), "color": Color(0.5, 0.4, 0.7)},
		{"shape": "box", "size": Vector3(1.7, 0.35, 0.2), "pos": Vector3(0, 0.6, -0.35), "color": Color(0.4, 0.3, 0.6)}]},
	{"id": "desk", "label": "Desk", "color": Color(0.6, 0.45, 0.3), "parts": [
		{"shape": "box", "size": Vector3(1.7, 0.8, 0.8), "pos": Vector3(0, 0.4, 0), "color": Color(0.6, 0.45, 0.3)}]},
	{"id": "fireplace", "label": "Fireplace", "color": Color(0.7, 0.3, 0.2), "parts": [
		{"shape": "box", "size": Vector3(1.5, 1.2, 0.5), "pos": Vector3(0, 0.6, 0), "color": Color(0.7, 0.3, 0.2)},
		{"shape": "box", "size": Vector3(0.6, 0.6, 0.1), "pos": Vector3(0, 0.7, 0.3), "color": Color(0.95, 0.6, 0.2)}]},
	{"id": "dining", "label": "Dining", "color": Color(0.7, 0.5, 0.3), "parts": [
		{"shape": "box", "size": Vector3(1.9, 0.8, 1.3), "pos": Vector3(0, 0.4, 0), "color": Color(0.7, 0.5, 0.3)}]},
]

const FURN_BLOCK := {
	"table": Vector3(1.6, 0.9, 1.0),
	"chair": Vector3(0.9, 1.0, 0.9),
	"lamp": Vector3(0.3, 1.8, 0.3),
	"rug": Vector3(1.7, 0.1, 1.4),
	"bed": Vector3(1.7, 0.6, 1.0),
	"couch": Vector3(1.7, 0.7, 0.9),
	"desk": Vector3(1.7, 0.9, 0.8),
	"fireplace": Vector3(1.5, 1.3, 0.5),
	"dining": Vector3(1.9, 0.9, 1.3),
}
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
var lawn_leaves := {}
var mowing := false
var cleaning := false
var mopping := false
# Yard chores (category 1).
var watering := false
# Watering the trees, bushes and flowers: walk to each plant with the can.
var watering_plants := false
var plants_watered := {}
const PLANT_IDS := ["tree", "bush", "flowers"]
var raking := false
var weeding := false
var sweeping := false
var picking := false
var edging := false
var weed_targets: Array[Node3D] = []
var stick_targets: Array[Node3D] = []
var deleting := false
var floor_tiles := {}
var floor_clean := {}
var furniture_nodes := {}
var prop_nodes := {}
# The prop id that stands on each cell, so a chore can ask for a tree or a
# chicken without looking inside the 3D scene.
var prop_ids := {}
# Things the child can see and change: the path, the lawn edge and the beds.
var path_tiles := {}
var edge_strips := {}
var bed_tiles := {}
var compost_marks: Array = []
# Job bubbles: a floating picture over each place where a job is done.
var task_bubbles := {}
var bubbles_on := false
var _bubble_time := 0.0
var _rub_moved := 0.0
var _rub_down := false
var _rub_last := Vector2.ZERO
var _disc_cache: ImageTexture = null
const RUB_STEP := 26.0
var weed_total := 6
const BED_CELLS := [Vector2i(0, 1), Vector2i(1, 1), Vector2i(2, 1), Vector2i(3, 2), Vector2i(4, 2), Vector2i(5, 2)]
const PATH_DIRTY := Color(0.62, 0.59, 0.52)
const PATH_CLEAN := Color(0.84, 0.83, 0.78)
const EDGE_DULL := Color(0.40, 0.50, 0.33)
const EDGE_NEAT := Color(0.64, 0.90, 0.44)
# Garden work: a chore that starts a tool and a set of plants to walk to.
var garden_chore := ""
var garden_tool := ""
var garden_cells: Array = []
var garden_done := {}
## Veg in the basket after a harvest, so "Store veg" has something to carry.
var veg_in_basket := 0

const GARDEN_JOBS := {
	"water_veg": ["vegplot", "can", "Walk to the veg and water it."],
	"compost_plants": ["tree", "bush", "flowers", "bucket", "Tip compost at each plant."],
	"compost_veg": ["vegplot", "bucket", "Tip compost on the veg."],
	"prune_bushes": ["bush", "shears", "Walk to the bushes and cut them."],
	"harvest_flowers": ["flowers", "basket", "Walk to the flowers and pick them."],
	"harvest_veg": ["vegplot", "basket", "Walk to the veg and pick it."],
	"store_veg": ["shed", "basket", "Carry the basket to the shed."],
}
var window_meshes: Array[MeshInstance3D] = []
var window_cleaned: Array = []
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
var character_screen: Control = null
var character_layer: CanvasLayer = null
var build_tool := "floor"
var build_kind := "wood"
var build_prop_id := ""
var house_node: Node3D
var grid_node: Node3D
# Day / night cycle.
var world_environment: WorldEnvironment
var environment: Environment
var sun_light: DirectionalLight3D
var day_timer := 0.0
var day_count := 1
var day_phase := "day"
var sky_root: Node3D = null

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
	_build_sky()
	_build_ground()
	_build_house()
	_build_grid()
	_build_lawn()
	_build_path()
	_build_edge()
	_build_beds()
	_build_player()
	_build_camera()
	_build_hud()
	day_count = Save.day_count()
	day_timer = 0.0
	day_phase = "day"
	if hud != null:
		hud.set_day(day_count, day_phase)
	_load_saved_props()
	_restore_lawn()
	_restore_yard_targets()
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

func _on_tasks_pressed() -> void:
	if build_mode:
		_exit_build()
	if hud != null:
		hud.show_tasks()

func _on_me_pressed() -> void:
	if build_mode:
		_exit_build()
	if character_screen != null:
		return
	Sfx.play("tap")
	character_layer = CanvasLayer.new()
	character_layer.layer = 20
	add_child(character_layer)
	var cs := preload("res://scripts/character_screen.gd").new()
	character_layer.add_child(cs)
	character_screen = cs
	cs.avatar_changed.connect(_on_avatar_changed)
	cs.closed.connect(_on_character_closed)
	cs.open(Save.avatar())

func _on_avatar_changed(a: Dictionary) -> void:
	Save.set_avatar(a)
	if player != null:
		player.apply_avatar(a)

func _on_character_closed() -> void:
	if character_layer != null:
		character_layer.queue_free()
		character_layer = null
	character_screen = null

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
	world_environment = world
	environment = env

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-58.0, -42.0, 0.0)
	sun.light_color = Color(1.0, 0.97, 0.9)
	sun.light_energy = 1.2
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 70.0
	add_child(sun)
	sun_light = sun

## Faint stars and a faint crescent moon, shown only at night.
func _build_sky() -> void:
	sky_root = Node3D.new()
	add_child(sky_root)
	var star_mat := _flat_material(Color(0.95, 0.95, 1.0, 0.7))
	# Scatter a few faint stars around the sky.
	for i in 48:
		var star := MeshInstance3D.new()
		var sphere := SphereMesh.new()
		sphere.radius = 0.18
		sphere.height = 0.36
		star.mesh = sphere
		star.material_override = star_mat
		var ang := randf() * TAU
		var elev := randf_range(0.35, 1.1)
		var r := 90.0
		star.position = Vector3(cos(ang) * r * cos(elev), r * sin(elev) + 20.0, sin(ang) * r * cos(elev))
		sky_root.add_child(star)
	# A faint crescent moon: a pale sphere with a darker sphere overlapping it.
	var moon := MeshInstance3D.new()
	var ms := SphereMesh.new()
	ms.radius = 3.0
	ms.height = 6.0
	moon.mesh = ms
	moon.material_override = _flat_material(Color(0.92, 0.92, 0.85, 0.85))
	moon.position = Vector3(40.0, 55.0, -60.0)
	sky_root.add_child(moon)
	var shadow := MeshInstance3D.new()
	var ss := SphereMesh.new()
	ss.radius = 2.6
	ss.height = 5.2
	shadow.mesh = ss
	shadow.material_override = _flat_material(Color(0.18, 0.22, 0.35, 1.0))
	shadow.position = moon.position + Vector3(1.6, 0.4, 0.6)
	sky_root.add_child(shadow)
	sky_root.visible = false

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
	furniture_nodes.clear()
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
	# Keep a door the child left open, also after a build edit.
	_apply_door_state(door_open)

	# Roof hides with the front.
	house_roof = Node3D.new()
	house.add_child(house_roof)
	_mesh_part(house_roof, "box", Vector3(outer_half_w * 2.0 + 1.0, 0.5, outer_half_d * 2.0 + 1.0), Vector3(0, wall_height + 0.25, 0), roof_col)
	if bool(plan.get("roof_garden", false)):
		_build_roof_garden(house_roof, outer_half_w, outer_half_d)

	# Furniture and fixtures inside the house.
	var furn_list: Variant = plan.get("furniture", [])
	if typeof(furn_list) == TYPE_ARRAY:
		for f in (furn_list as Array):
			if typeof(f) != TYPE_DICTIONARY:
				continue
			var fd: Dictionary = f
			var fid := str(fd.get("id", ""))
			var entry := _furn_entry(fid)
			if entry.is_empty():
				continue
			var fx := int(fd.get("fx", 0))
			var fz := int(fd.get("fz", 0))
			var rot := int(fd.get("rot", 0))
			_build_furniture(fid, fx, fz, rot)

	window_cleaned.clear()
	window_cleaned.resize(window_meshes.size())
	for i in window_cleaned.size():
		window_cleaned[i] = false
	# Keep the windows clean if that chore is already paid, so a rebuild
	# (growth or edit) does not make a clean house dirty again.
	if str(Save.chore_state(WINDOWS_CHORE)) == "paid":
		for win in window_meshes:
			win.material_override = _material(WINDOW_CLEAN)
		for i in window_cleaned.size():
			window_cleaned[i] = true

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

## Build one furniture item at floor cell (fx, fz).
func _build_furniture(id: String, fx: int, fz: int, rot_deg := 0) -> void:
	var entry := _furn_entry(id)
	if entry.is_empty():
		return
	if fx < 0 or fx >= house_cols or fz < 0 or fz >= house_rows:
		return
	var root := Node3D.new()
	root.position = Vector3(-half_w + (fx + 0.5) * TILE_W, 0.0, house_z - half_d + (fz + 0.5) * TILE_D)
	root.rotation_degrees.y = rot_deg
	house_node.add_child(root)
	for part in entry["parts"]:
		var mi := MeshInstance3D.new()
		mi.mesh = _mesh(str(part["shape"]), part["size"])
		mi.position = part["pos"]
		mi.material_override = _material(part["color"])
		root.add_child(mi)
	# Collision.
	var bsize: Vector3 = FURN_BLOCK.get(id, Vector3(1.0, 1.0, 1.0))
	var body := StaticBody3D.new()
	var cs := CollisionShape3D.new()
	var box := BoxShape3D.new()
	box.size = bsize
	cs.shape = box
	cs.position.y = bsize.y * 0.5
	body.add_child(cs)
	root.add_child(body)
	body.set_meta("furn_id", id)
	furniture_nodes[Vector2i(fx, fz)] = root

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

## The paved path along the front of the lawn. Without it the child has to
## guess where to sweep.
func _build_path() -> void:
	for cell in _path_cells():
		var tile := MeshInstance3D.new()
		var plane := PlaneMesh.new()
		plane.size = Vector2(lawn_cell * 0.98, lawn_cell * 0.98)
		tile.mesh = plane
		tile.position = Vector3(lawn_x + (cell.x + 0.5) * lawn_cell, 0.045, lawn_z + (cell.y + 0.5) * lawn_cell)
		tile.material_override = _material(PATH_DIRTY)
		add_child(tile)
		path_tiles[cell] = tile

## The neat edge strip around the lawn, one piece per border cell.
func _build_edge() -> void:
	for cell in _edge_cells():
		var strips: Array = []
		var cx := lawn_x + (cell.x + 0.5) * lawn_cell
		var cz := lawn_z + (cell.y + 0.5) * lawn_cell
		if cell.y == 0:
			strips.append(_edge_strip(Vector3(cx, 0.06, lawn_z + 0.15), Vector3(lawn_cell, 0.08, 0.3)))
		if cell.y == lawn_rows - 1:
			strips.append(_edge_strip(Vector3(cx, 0.06, lawn_z + lawn_rows * lawn_cell - 0.15), Vector3(lawn_cell, 0.08, 0.3)))
		if cell.x == 0:
			strips.append(_edge_strip(Vector3(lawn_x + 0.15, 0.06, cz), Vector3(0.3, 0.08, lawn_cell)))
		if cell.x == lawn_cols - 1:
			strips.append(_edge_strip(Vector3(lawn_x + lawn_cols * lawn_cell - 0.15, 0.06, cz), Vector3(0.3, 0.08, lawn_cell)))
		edge_strips[cell] = strips

func _edge_strip(pos: Vector3, box_size: Vector3) -> MeshInstance3D:
	var m := MeshInstance3D.new()
	var b := BoxMesh.new()
	b.size = box_size
	m.mesh = b
	m.position = pos
	m.material_override = _material(EDGE_DULL)
	add_child(m)
	return m

## Two garden beds with dark soil, so the weeds have a place to grow.
func _build_beds() -> void:
	for cell in BED_CELLS:
		if cell.x >= lawn_cols or cell.y >= lawn_rows:
			continue
		var soil := MeshInstance3D.new()
		var plane := PlaneMesh.new()
		plane.size = Vector2(lawn_cell * 0.96, lawn_cell * 0.96)
		soil.mesh = plane
		soil.position = Vector3(lawn_x + (cell.x + 0.5) * lawn_cell, 0.05, lawn_z + (cell.y + 0.5) * lawn_cell)
		soil.material_override = _material(Color(0.34, 0.24, 0.15))
		add_child(soil)
		bed_tiles[cell] = soil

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
	hud.water_pressed.connect(_on_water_pressed)
	hud.rake_pressed.connect(_on_rake_pressed)
	hud.weed_pressed.connect(_on_weed_pressed)
	hud.sweep_pressed.connect(_on_sweep_pressed)
	hud.pick_pressed.connect(_on_pick_pressed)
	hud.edge_pressed.connect(_on_edge_pressed)
	hud.plantflowers_pressed.connect(_on_plantflowers_pressed)
	hud.watertrees_pressed.connect(_on_watertrees_pressed)
	hud.compostplants_pressed.connect(_on_compostplants_pressed)
	hud.plantveg_pressed.connect(_on_plantveg_pressed)
	hud.watervedg_pressed.connect(_on_watervedg_pressed)
	hud.compostveg_pressed.connect(_on_compostveg_pressed)
	hud.harvestveg_pressed.connect(_on_harvestveg_pressed)
	hud.storeveg_pressed.connect(_on_storeveg_pressed)
	hud.sellveg_pressed.connect(_on_sellveg_pressed)
	hud.planttree_pressed.connect(_on_planttree_pressed)
	hud.prunebushes_pressed.connect(_on_prunebushes_pressed)
	hud.harvestflowers_pressed.connect(_on_harvestflowers_pressed)
	hud.gutters_pressed.connect(_on_gutters_pressed)
	hud.fire_pressed.connect(_on_fire_pressed)
	hud.repair_pressed.connect(_on_repair_pressed)
	hud.trash_pressed.connect(_on_trash_pressed)
	hud.dishes_pressed.connect(_on_dishes_pressed)
	hud.sweepfloor_pressed.connect(_on_sweepfloor_pressed)
	hud.dust_pressed.connect(_on_dust_pressed)
	hud.makebed_pressed.connect(_on_makebed_pressed)
	hud.zoom_pressed.connect(_on_zoom_pressed)
	hud.delete_pressed.connect(_on_delete_pressed)
	hud.turn_pressed.connect(_on_turn_pressed)
	hud.home_pressed.connect(_on_home_pressed)
	hud.build_pressed.connect(_on_build_pressed)
	hud.build_done_pressed.connect(_exit_build)
	hud.me_pressed.connect(_on_me_pressed)
	hud.tasks_pressed.connect(_on_tasks_pressed)
	hud.simple_chore_pressed.connect(_on_simple_chore_pressed)
	# Register pet / farm / market chores, each with its category.
	for sc in [
		["feed_dog", "Feed the dog", "Pets"], ["feed_cat", "Feed the cat", "Pets"],
		["wash_dog", "Wash the dog", "Pets"], ["play_pet", "Play with pet", "Pets"],
		["pet_cat", "Pet the cat", "Pets"], ["clean_litter", "Clean litter", "Pets"],
		["walk_dog", "Walk the dog", "Pets"], ["feed_fish", "Feed the fish", "Pets"],
		["clean_fish_tank", "Clean fish tank", "Pets"],
		["feed_chickens", "Feed chickens", "Farm"], ["collect_eggs", "Collect eggs", "Farm"],
		["sell_eggs", "Sell eggs", "Farm"], ["feed_cows", "Feed cows", "Farm"],
		["milk_cow", "Milk cow", "Farm"], ["sell_milk", "Sell milk", "Farm"],
		["feed_sheep", "Feed sheep", "Farm"], ["shear_sheep", "Shear sheep", "Farm"],
		["sell_wool", "Sell wool", "Farm"], ["feed_pig", "Feed pig", "Farm"],
		["collect_truffles", "Collect truffles", "Farm"], ["feed_horse", "Feed horse", "Farm"],
		["brush_horse", "Brush horse", "Farm"], ["collect_manure", "Collect manure", "Farm"],
		["buy_seeds", "Buy seeds", "Market"], ["buy_feed", "Buy animal feed", "Market"],
		["sell_stall", "Sell at stall", "Market"],
	]:
		hud.register_simple_chore(sc[0], sc[1], sc[2])
	hud.build_tool_pressed.connect(_on_build_tool)
	hud.build_kind_pressed.connect(_on_build_kind)
	hud.build_category_pressed.connect(_on_build_category)
	hud.build_grow_pressed.connect(_on_build_grow)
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

func _furn_entry(id: String) -> Dictionary:
	for item in FURNITURE:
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
	prop_ids[cell] = id
	# A new tree or chicken can open a closed chore.
	_refresh_chore_locks()

## Buy a thing that costs points, then place it. Called after the child says
## Yes to "Spend 30 points?".
func _buy_and_place(id: String, cell: Vector2i, rot_deg: int, cost: int) -> void:
	if not Save.spend(cost, "buy a %s" % id):
		return
	_place_prop(id, cell, rot_deg)
	Save.add_prop(id, cell, rot_deg)
	hud.set_points(Save.points())
	hud.popup_spend(cost)
	hud.set_hint("Placed. Tap again for more.")
	Sfx.play("place")
	if ghost != null:
		ghost.visible = false

func _remove_prop(cell: Vector2i) -> void:
	var prop: Node = prop_nodes.get(cell)
	if prop != null:
		prop.queue_free()
	prop_nodes.erase(cell)
	prop_ids.erase(cell)
	occupied.erase(cell)
	Save.remove_prop(cell)
	_refresh_chore_locks()

func _load_saved_props() -> void:
	for p in Save.world["props"]:
		var id := str(p.get("id", ""))
		var cell := Vector2i(int(p.get("x", 0)), int(p.get("z", 0)))
		if id != "" and _entry(id).size() > 0:
			_place_prop(id, cell, int(p.get("rot", 0)))

func _on_prop_picked(id: String) -> void:
	Sfx.play("tap")
	if build_mode:
		if id == "":
			# A second tap on the same card stops placing it.
			build_prop_id = ""
			if build_tool == "yard":
				hud.set_hint("Tap a thing, then tap the yard.")
			return
		# In build mode the yard group is the only path through prop_picked;
		# furniture comes in through build_kind (house group).
		build_prop_id = id
		build_tool = "yard"
		build_kind = ""
		hud.set_build_category("yard")
		hud.set_build_tool(build_tool)
		_fit_build_camera(false)
		hud.set_hint("Tap the yard to place %s." % id)
		return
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
	# A rub of the finger does the running job, one small step at a time. A
	# finger on a phone sends touch events and a mouse sends mouse events, so
	# both are read, and the gap between two points counts when a drag step
	# carries no relative motion.
	if event is InputEventScreenTouch:
		var touch := event as InputEventScreenTouch
		_rub_down = touch.pressed
		_rub_last = touch.position
		if not touch.pressed:
			_rub_moved = 0.0
	elif event is InputEventScreenDrag:
		var drag := event as InputEventScreenDrag
		_rub_add(drag.relative.length() if drag.relative.length() > 0.05 else drag.position.distance_to(_rub_last))
		_rub_last = drag.position
	elif event is InputEventMouseButton:
		var rub := event as InputEventMouseButton
		if rub.button_index == MOUSE_BUTTON_LEFT:
			_rub_down = rub.pressed
			_rub_last = rub.position
			if not rub.pressed:
				_rub_moved = 0.0
	elif event is InputEventMouseMotion:
		var move := event as InputEventMouseMotion
		if _rub_down:
			_rub_add(move.relative.length() if move.relative.length() > 0.05 else move.position.distance_to(_rub_last))
		_rub_last = move.position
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
					if cost > 0:
						# Points cost points: ask first. Nothing is spent until Yes.
						var bought := selected_id
						var where := cell
						var what := str(_entry(bought).get("label", bought)).to_lower()
						hud.confirm_spend(cost, what, func() -> void:
							_buy_and_place(bought, where, rot_deg, cost))
						return
					_place_prop(selected_id, cell, rot_deg)
					Save.add_prop(selected_id, cell, rot_deg)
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
	# A job is running: a tap of the finger is one rub of the hand on the job.
	if _job_running():
		_rub_tick()
		return
	# A tap on a floating job picture starts that job.
	if _bubble_tapped(screen):
		return
	# Yard chore tap targets (weeds, sticks).
	var gp := _ground_point(screen)
	if weeding:
		for t in weed_targets:
			if t.visible and t.global_position.distance_to(gp) <= 1.8:
				_weed_tap(t)
				return
	if picking:
		for t in stick_targets:
			if t.visible and t.global_position.distance_to(gp) <= 1.8:
				_stick_tap(t)
				return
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

## Put the door leaf and its block box in one state at once, with no tween.
## A build edit builds the door again, so the state is put back each time.
func _apply_door_state(open: bool) -> void:
	door_open = open
	if door_pivot != null:
		door_pivot.rotation.y = deg_to_rad(95.0) if open else 0.0
	if door_body != null and door_body.get_child_count() > 0:
		var shape := door_body.get_child(0) as CollisionShape3D
		if shape != null:
			shape.set_deferred("disabled", open)

# --- build mode ----------------------------------------------------------

func _on_build_pressed() -> void:
	if build_mode:
		return
	Sfx.play("tap")
	build_mode = true
	mowing = false
	cleaning = false
	mopping = false
	watering = false
	raking = false
	weeding = false
	sweeping = false
	picking = false
	edging = false
	deleting = false
	selected_id = ""
	if hud != null:
		hud.set_deleting(false)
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
	# The house group comes first, as the child asks for it most.
	hud.set_build_category("house")
	hud.set_build_tool(build_tool)
	hud.set_build_kind(build_kind)
	hud.set_hint("Tap a tile to change the floor.")
	_show_plan_floor()
	_fit_build_camera()

func _exit_build() -> void:
	if not build_mode:
		return
	build_mode = false
	# A new wall may stand where the child is. Move him off it first.
	_unstick_player()
	var pp := player.global_position
	inside = pp.z < house_z + half_d - 0.05 and absf(pp.x) < half_w + 0.2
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
	if inside:
		# The door leaf hides with the front wall, so a shut door would be an
		# unseen wall. Leave the door open, so the child can walk out.
		_apply_door_state(true)
		hud.set_hint("Walk out of the door.")
	else:
		hud.set_hint("Pick a thing. Tap the yard.")
	Sfx.play("tap")

## Look straight down at the whole house. The view is flat (orthographic),
## so the walls do not lean over the floor near the screen edges.
func _fit_build_camera(house_view: bool = true) -> void:
	# A perspective view from an angle, so the build screen keeps the depth and
	# shadows of play mode, while still showing the grid for editing.
	camera.projection = Camera3D.PROJECTION_PERSPECTIVE
	camera.fov = 46.0
	if house_view:
		var centre := Vector3(0.0, 0.0, house_z)
		camera.position = centre + Vector3(0.0, 24.0, 24.0)
		camera.look_at(centre, Vector3.UP)
	else:
		# Fit the whole yard.
		var min_x := player_min.x
		var max_x := player_max.x
		var min_z := player_min.y
		var max_z := player_max.y
		var cx := (min_x + max_x) * 0.5
		var cz := (min_z + max_z) * 0.5
		var centre := Vector3(cx, 0.0, cz)
		camera.position = centre + Vector3(0.0, 32.0, 32.0)
		camera.look_at(centre, Vector3.UP)

## Switch the build bar between the House group and the Yard group.
func _on_build_category(category: String) -> void:
	if not build_mode:
		return
	Sfx.play("tap")
	hud.set_build_category(category)
	if category == "yard":
		build_tool = "yard"
		build_prop_id = ""
		hud.set_build_tool(build_tool)
		hud.set_hint("Tap a thing, then tap the yard.")
		_fit_build_camera(false)
		return
	build_prop_id = ""
	build_kind = "wood"
	build_tool = "floor"
	hud.set_build_tool(build_tool)
	hud.set_build_kind(build_kind)
	hud.set_hint("Tap a tile to change the floor.")
	_fit_build_camera(true)

func _on_build_tool(tool: String) -> void:
	build_tool = tool
	hud.set_build_tool(tool)
	Sfx.play("tap")
	if tool == "floor":
		hud.set_hint("Tap a tile to change the floor.")
	elif tool == "furn":
		hud.set_hint("Tap a floor tile to place furniture.")
	elif tool == "yard":
		hud.set_hint("Tap the yard to place a thing.")
	else:
		hud.set_hint("Tap a wall line to take it down or put it up.")

func _on_build_kind(kind: String) -> void:
	build_kind = kind
	if _furn_entry(kind).is_empty():
		build_tool = "floor"
	else:
		build_tool = "furn"
	hud.set_build_tool(build_tool)
	hud.set_build_kind(kind)
	Sfx.play("tap")
	if build_tool == "floor":
		hud.set_hint("Tap a tile to make it %s." % kind)
	else:
		hud.set_hint("Tap a floor tile to place %s." % kind)

func _on_build_grow(side: String) -> void:
	if not build_mode:
		return
	Sfx.play("tap")
	_grow_house(side)

## Grow the house by one row or column on the given side. Existing cells keep
## their place where the side allows it; the floor and the mop state follow.
func _grow_house(side: String) -> void:
	if side == "back":
		if hud != null:
			hud.set_hint("You can grow front, left or right. Not the back.")
		return
	var old_cols := house_cols
	var old_rows := house_rows
	var old_house_z := house_z
	var old_half_w := half_w
	var old_half_d := half_d
	# Shifts applied to existing cell indices.
	var dx := 0
	var dz := 0
	var floor_shift_x := 0  # new fx = old fx + floor_shift_x (for existing cells)
	var floor_shift_z := 0
	# New floor array built from the old one with a remap.
	match side:
		"right":
			plan["cols"] = old_cols + 1
		"left":
			plan["cols"] = old_cols + 1
			dx = 1
			floor_shift_x = 1
		"front":
			plan["rows"] = old_rows + 1
		_:
			hud.set_hint("Pick a side to grow.")
			return

	# Remap the floor list to the new stride.
	var new_cols := int(plan.get("cols", old_cols))
	var new_rows := int(plan.get("rows", old_rows))
	var old_floor: Array = _floor_list()  # old stride old_cols
	# Build old lookup by (fx, fz) using old stride.
	var new_floor: Array = []
	new_floor.resize(new_cols * new_rows)
	for i in new_floor.size():
		new_floor[i] = "wood"
	for nfx in new_cols:
		for nfz in new_rows:
			var ofx := nfx - floor_shift_x
			var ofz := nfz - floor_shift_z
			if ofx < 0 or ofx >= old_cols or ofz < 0 or ofz >= old_rows:
				continue
			var old_index := ofz * old_cols + ofx
			if old_index >= 0 and old_index < old_floor.size():
				new_floor[nfz * new_cols + nfx] = str(old_floor[old_index])
	plan["floor"] = new_floor

	# Remap inner walls.
	var v: Array = []
	for e in plan.get("inner_walls_v", []):
		if typeof(e) == TYPE_ARRAY and (e as Array).size() >= 2:
			v.append([int(e[0]) + floor_shift_x, int(e[1]) + floor_shift_z])
	plan["inner_walls_v"] = v
	var h: Array = []
	for e in plan.get("inner_walls_h", []):
		if typeof(e) == TYPE_ARRAY and (e as Array).size() >= 2:
			h.append([int(e[0]) + floor_shift_x, int(e[1]) + floor_shift_z])
	plan["inner_walls_h"] = h

	# Remap furniture cells the same way as the floor, so placed items stay
	# on the same tiles after the house grows.
	var furn_list: Variant = plan.get("furniture", [])
	if typeof(furn_list) == TYPE_ARRAY:
		var new_furn: Array = []
		for f in (furn_list as Array):
			if typeof(f) != TYPE_DICTIONARY:
				continue
			var fd: Dictionary = (f as Dictionary).duplicate(true)
			var nfx := int(fd.get("fx", 0)) + floor_shift_x
			var nfz := int(fd.get("fz", 0)) + floor_shift_z
			if nfx < 0 or nfx >= new_cols or nfz < 0 or nfz >= new_rows:
				continue
			fd["fx"] = nfx
			fd["fz"] = nfz
			new_furn.append(fd)
		plan["furniture"] = new_furn

	# house_z shift for front/back growth: keep the opposite edge fixed.
	if side == "front":
		plan["house_z"] = old_house_z + (TILE_D * 0.5)
	elif side == "back":
		plan["house_z"] = old_house_z - (TILE_D * 0.5)
	else:
		plan["house_z"] = old_house_z

	# Player bounds follow the house.
	var b: Array = plan.get("player_bounds", [-21.0, -27.3, 21.0, 21.0])
	if b.size() >= 4:
		match side:
			"front":
				b[3] = float(b[3]) + (TILE_D * 0.5)
			"back":
				b[1] = float(b[1]) - (TILE_D * 0.5)
			"left":
				b[0] = float(b[0]) - (TILE_W * 0.5)
			"right":
				b[2] = float(b[2]) + (TILE_W * 0.5)
		plan["player_bounds"] = b

	# Apply plan into vars.
	_apply_plan()
	# Shift mop state for moves that change cell indices.
	if dx != 0 or dz != 0:
		Save.shift_mopped(dx, dz)
	# Shift the player so they stay in the same spot relative to the house.
	# Existing cells stay in place for front/back growth; for left/right they
	# shift by half a tile, so the player shifts with them.
	var delta := Vector3.ZERO
	if side == "left":
		delta.x = TILE_W * 0.5
	elif side == "right":
		delta.x = -TILE_W * 0.5
	if player != null:
		player.position += delta
		player.min_x = player_min.x
		player.min_z = player_min.y
		player.max_x = player_max.x
		player.max_z = player_max.y

	# Rebuild house and grid.
	_rebuild_house()
	Save.set_house_plan(plan)
	if build_mode:
		_fit_build_camera()
	hud.set_hint("Grew %s. Tap more or Done." % side)

## A tap in build mode. The cell comes from the ground point under the finger.
func _build_tap(screen: Vector2) -> void:
	var p := _ground_point(screen)
	# Yard items are placed on the yard grid, not inside the house, so handle
	# them before the house-bounds check.
	if build_tool == "yard":
		_build_yard_tap(_cell_of(p))
		return
	var fx := int(floor((p.x + half_w) / TILE_W))
	var fz := int(floor((p.z - house_z + half_d) / TILE_D))
	if fx < 0 or fx >= house_cols or fz < 0 or fz >= house_rows:
		hud.set_hint("Tap inside the house.")
		return
	if build_tool == "floor":
		_set_floor_kind(fx, fz, build_kind)
	elif build_tool == "furn":
		_build_furn_tap(fx, fz)
	elif build_tool == "yard":
		_build_yard_tap(_cell_of(p))
	else:
		_tap_edge(fx, fz, p)

## Place or remove a yard prop while in build mode.
func _build_yard_tap(cell: Vector2i) -> void:
	if prop_nodes.has(cell):
		_remove_prop(cell)
		Sfx.play("remove")
		hud.set_hint("Removed. Tap to place more.")
		return
	if build_prop_id == "" or _entry(build_prop_id).is_empty():
		hud.set_hint("Pick a thing first.")
		return
	if absi(cell.x) > yard_cells or absi(cell.y) > yard_cells:
		hud.set_hint("Cannot place here.")
		return
	if occupied.has(cell):
		hud.set_hint("Cannot place here.")
		return
	if _in_house(cell.x * CELL, cell.y * CELL):
		hud.set_hint("Cannot place here.")
		return
	if _cell_of(player.global_position) == cell:
		hud.set_hint("Cannot place here.")
		return
	if not _can_afford(build_prop_id):
		var entry := _entry(build_prop_id)
		hud.set_hint("You need %d points for a %s." % [int(entry.get("cost", 0)), str(entry.get("label", build_prop_id)).to_lower()])
		return
	var rot_deg := 0
	_place_prop(build_prop_id, cell, rot_deg)
	Save.add_prop(build_prop_id, cell, rot_deg)
	var cost := int(_entry(build_prop_id).get("cost", 0))
	if cost > 0:
		Save.spend(cost, "buy a %s" % build_prop_id)
		hud.set_points(Save.points())
	Sfx.play("place")
	hud.set_hint("%s placed. Tap more or Done." % build_prop_id)

## Place or remove furniture on a floor cell.
func _build_furn_tap(fx: int, fz: int) -> void:
	var cell := Vector2i(fx, fz)
	if furniture_nodes.has(cell):
		# Remove.
		var node: Node = furniture_nodes[cell]
		if node != null:
			node.queue_free()
		furniture_nodes.erase(cell)
		var list: Array = plan.get("furniture", []) if typeof(plan.get("furniture", [])) == TYPE_ARRAY else []
		for i in range(list.size() - 1, -1, -1):
			var f: Variant = list[i]
			if typeof(f) == TYPE_DICTIONARY and int((f as Dictionary).get("fx", -999)) == fx and int((f as Dictionary).get("fz", -999)) == fz:
				list.remove_at(i)
		plan["furniture"] = list
		Save.set_house_plan(plan)
		Sfx.play("remove")
		hud.set_hint("Removed. Tap to place more.")
		return
	if build_kind == "" or _furn_entry(build_kind).is_empty():
		hud.set_hint("Pick a furniture item first.")
		return
	# Place.
	_build_furniture(build_kind, fx, fz, 0)
	var list: Array = plan.get("furniture", []) if typeof(plan.get("furniture", [])) == TYPE_ARRAY else []
	list.append({"id": build_kind, "fx": fx, "fz": fz, "rot": 0})
	plan["furniture"] = list
	Save.set_house_plan(plan)
	Sfx.play("place")
	hud.set_hint("%s placed. Tap more or Done." % build_kind.capitalize())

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

## True when a point sits on a wall: the child would be stuck inside it.
func _on_a_wall(p: Vector3) -> bool:
	var lx := p.x + half_w
	var lz := p.z - house_z + half_d
	for e in plan.get("inner_walls_v", []):
		if typeof(e) != TYPE_ARRAY or (e as Array).size() < 2:
			continue
		var iv := int(e[0])
		var jv := int(e[1])
		if absf(lx - iv * TILE_W) < 0.55 and lz > jv * TILE_D - 0.5 and lz < (jv + 1) * TILE_D + 0.5:
			return true
	for e in plan.get("inner_walls_h", []):
		if typeof(e) != TYPE_ARRAY or (e as Array).size() < 2:
			continue
		var ih := int(e[0])
		var jh := int(e[1])
		if absf(lz - jh * TILE_D) < 0.55 and lx > ih * TILE_W - 0.5 and lx < (ih + 1) * TILE_W + 0.5:
			return true
	return false

## A new wall can stand where the child is. Move the child to the nearest free
## floor cell, so no edit traps him in a wall.
func _unstick_player() -> void:
	if player == null:
		return
	var p := player.global_position
	if not _on_a_wall(p):
		return
	var best := p
	var best_d := 1e20
	for fx in house_cols:
		for fz in house_rows:
			var c := Vector3(-half_w + (fx + 0.5) * TILE_W, p.y, house_z - half_d + (fz + 0.5) * TILE_D)
			if _on_a_wall(c):
				continue
			var d := p.distance_to(c)
			if d < best_d:
				best_d = d
				best = c
	if best_d < 1e19:
		player.global_position = best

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
		hud.set_hint("Walk on the grass. Rub the screen to cut it.")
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
		hud.set_hint("Walk inside. Rub the screen to mop." if inside else "Go inside the house. Mop the floor.")
	# Yard chores.
	if Save.chore_state(WATER_LAWN_CHORE) == "paid":
		_restore_watered()
		hud.set_water_done()
	else:
		hud.set_water_ready()
	if Save.chore_state(RAKE_LEAVES_CHORE) == "paid":
		hud.set_rake_done()
	else:
		hud.set_rake_ready()
	if Save.chore_state(WEED_BEDS_CHORE) == "paid":
		hud.set_weed_done()
	else:
		hud.set_weed_ready()
	if Save.chore_state(SWEEP_PATH_CHORE) == "paid":
		hud.set_sweep_done()
	else:
		hud.set_sweep_ready()
	if Save.chore_state(PICK_STICKS_CHORE) == "paid":
		hud.set_pick_done()
	else:
		hud.set_pick_ready()
	if Save.chore_state(EDGE_LAWN_CHORE) == "paid":
		hud.set_edge_done()
	else:
		hud.set_edge_ready()
	# House chores.
	if Save.chore_state(GUTTERS_CHORE) == "paid":
		hud.set_gutters_done()
	else:
		hud.set_gutters_ready()
	if Save.chore_state(FIRE_CHORE) == "paid":
		hud.set_fire_done()
	else:
		hud.set_fire_ready()
	if Save.chore_state(REPAIR_CHORE) == "paid":
		hud.set_repair_done()
	else:
		hud.set_repair_ready()
	if Save.chore_state(TRASH_CHORE) == "paid":
		hud.set_trash_done()
	else:
		hud.set_trash_ready()
	if Save.chore_state(DISHES_CHORE) == "paid":
		hud.set_dishes_done()
	else:
		hud.set_dishes_ready()
	if Save.chore_state(SWEEP_FLOOR_CHORE) == "paid":
		hud.set_sweepfloor_done()
	else:
		hud.set_sweepfloor_ready()
	if Save.chore_state(DUST_CHORE) == "paid":
		hud.set_dust_done()
	else:
		hud.set_dust_ready()
	if Save.chore_state(MAKE_BED_CHORE) == "paid":
		hud.set_makebed_done()
	else:
		hud.set_makebed_ready()
	# Simple chores (pet / farm / market).
	for c in hud.simple_chores:
		var cid: String = str(c.get("id", ""))
		if Save.chore_state(cid) == "paid":
			hud.set_simple_done(cid)
		else:
			hud.set_simple_ready(cid)
	# Garden chores.
	var garden_pairs := [[PLANT_FLOWERS_CHORE, hud.set_plantflowers_done, hud.set_plantflowers_ready], [WATER_TREES_CHORE, hud.set_watertrees_done, hud.set_watertrees_ready], [COMPOST_PLANTS_CHORE, hud.set_compostplants_done, hud.set_compostplants_ready], [PLANT_VEG_CHORE, hud.set_plantveg_done, hud.set_plantveg_ready], [WATER_VEG_CHORE, hud.set_watervedg_done, hud.set_watervedg_ready], [COMPOST_VEG_CHORE, hud.set_compostveg_done, hud.set_compostveg_ready], [HARVEST_VEG_CHORE, hud.set_harvestveg_done, hud.set_harvestveg_ready], [STORE_VEG_CHORE, hud.set_storeveg_done, hud.set_storeveg_ready], [SELL_VEG_CHORE, hud.set_sellveg_done, hud.set_sellveg_ready], [PLANT_TREE_CHORE, hud.set_planttree_done, hud.set_planttree_ready], [PRUNE_BUSHES_CHORE, hud.set_prunebushes_done, hud.set_prunebushes_ready], [HARVEST_FLOWERS_CHORE, hud.set_harvestflowers_done, hud.set_harvestflowers_ready]]
	for gp in garden_pairs:
		if Save.chore_state(gp[0]) == "paid":
			(gp[1] as Callable).call()
		else:
			(gp[2] as Callable).call()
	_refresh_chore_locks()

## Tell the task list which chores are closed, and why. A chore that needs a
## plant or an animal is closed until that thing stands in the yard.
func _refresh_chore_locks() -> void:
	if hud == null:
		return
	hud.set_chore_locks(_chore_locks())
	_refresh_task_bubbles()

func _chore_locks() -> Dictionary:
	var have := {}
	for cell in prop_ids:
		have[str(prop_ids[cell])] = true
	var locks := {}
	# Garden: the plant must stand in the yard first. A tree also does for
	# the flower bed, because both are watered with the same can. The value is
	# the price of the plant, or 0 when the plant is free.
	if not (have.has("tree") or have.has("bush") or have.has("flowers")):
		locks["Water trees"] = int(_entry("tree").get("cost", 0))
	if not have.has("bush"):
		locks["Prune bushes"] = int(_entry("bush").get("cost", 0))
	if not have.has("flowers"):
		locks["Harvest flowers"] = int(_entry("flowers").get("cost", 0))
	# The veg needs a veg plot, and the shed needs a plot and a full basket.
	if not have.has("vegplot"):
		for name in ["Water veg", "Compost veg", "Harvest veg", "Store veg", "Sell veg"]:
			locks[str(name)] = int(_entry("vegplot").get("cost", 0))
	elif veg_in_basket <= 0 and Save.chore_state(HARVEST_VEG_CHORE) != "paid":
		locks["Store veg"] = 0
	if not have.has("shed"):
		locks["Store veg"] = 0
	# Pets and farm animals. Only the chicken is for sale so far.
	var animal_chores := {
		"dog": ["Feed the dog", "Wash the dog", "Walk the dog", "Play with pet"],
		"cat": ["Feed the cat", "Pet the cat", "Clean litter"],
		"fish": ["Feed the fish", "Clean fish tank"],
		"chicken": ["Feed chickens", "Collect eggs", "Sell eggs"],
		"cow": ["Feed cows", "Milk cow", "Sell milk"],
		"sheep": ["Feed sheep", "Shear sheep", "Sell wool"],
		"pig": ["Feed pig", "Collect truffles"],
		"horse": ["Feed horse", "Brush horse"],
	}
	for animal in animal_chores:
		if have.has(animal):
			continue
		var price := int(_entry(animal).get("cost", 0))
		for name in animal_chores[animal]:
			locks[str(name)] = price
	return locks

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
	hud.set_hint("Walk inside. Rub the screen to mop." if inside else "Go inside the house. Mop the floor.")

func _stop_busy_chores() -> void:
	if watering_plants:
		watering_plants = false
		if player != null:
			player.set_watering(false)
		if hud != null:
			hud.set_watertrees_ready()
	if garden_chore != "":
		_hud_garden_ready(garden_chore)
		garden_chore = ""
		garden_cells = []
		garden_done = {}
		if player != null:
			player.set_tool("")
	if mowing:
		mowing = false; player.set_mowing(false); hud.set_mow_ready()
	if mopping:
		mopping = false; player.set_mopping(false); hud.set_mop_ready()
	if watering:
		watering = false; hud.set_water_ready()
	if raking:
		raking = false; hud.set_rake_ready()
	if weeding:
		weeding = false; hud.set_weed_ready()
	if sweeping:
		sweeping = false; hud.set_sweep_ready()
	if picking:
		picking = false; hud.set_pick_ready()
	if edging:
		edging = false; hud.set_edge_ready()

func _on_water_pressed() -> void:
	if Save.chore_state(WATER_LAWN_CHORE) == "paid" or watering:
		return
	Sfx.play("tap")
	_stop_busy_chores()
	watering = true
	hud.set_watering(float(_watered_count()) / float(_lawn_total()))
	hud.set_hint("Walk on the grass. Rub the screen to water it.")

func _on_rake_pressed() -> void:
	if Save.chore_state(RAKE_LEAVES_CHORE) == "paid" or raking:
		return
	Sfx.play("tap")
	_stop_busy_chores()
	_spawn_leaves()
	raking = true
	hud.set_raking(float(_raked_count()) / float(_lawn_total()))
	hud.set_hint("Walk on the leaves. Rub the screen to rake them.")

func _on_weed_pressed() -> void:
	if Save.chore_state(WEED_BEDS_CHORE) == "paid" or weeding:
		return
	Sfx.play("tap")
	_stop_busy_chores()
	_spawn_weeds()
	weeding = true
	hud.set_weeding(float(Save.weeded_count()) / float(maxi(weed_targets.size(), 1)))
	hud.set_hint("Walk to the weeds. Rub the screen to pull them.")

func _on_sweep_pressed() -> void:
	if Save.chore_state(SWEEP_PATH_CHORE) == "paid" or sweeping:
		return
	Sfx.play("tap")
	_stop_busy_chores()
	sweeping = true
	hud.set_sweeping(float(_swept_count()) / float(maxi(_path_cells().size(), 1)))
	hud.set_hint("Walk on the path. Rub the screen to sweep it.")

func _on_pick_pressed() -> void:
	if Save.chore_state(PICK_STICKS_CHORE) == "paid" or picking:
		return
	Sfx.play("tap")
	_stop_busy_chores()
	_spawn_sticks()
	picking = true
	hud.set_picking(float(Save.sticks_count()) / float(maxi(stick_targets.size(), 1)))
	hud.set_hint("Walk to the sticks. Rub the screen to pick them up.")

func _on_edge_pressed() -> void:
	if Save.chore_state(EDGE_LAWN_CHORE) == "paid" or edging:
		return
	Sfx.play("tap")
	_stop_busy_chores()
	edging = true
	hud.set_edging(float(_edged_count()) / float(maxi(_edge_cells().size(), 1)))
	hud.set_hint("Walk around the edge of the lawn.")

func _instant_chore(chore_id: String, done_cb: Callable, label: String, points: int, spend_points: int) -> void:
	if Save.chore_state(chore_id) == "paid":
		return
	Sfx.play("tap")
	if spend_points > 0:
		if not Save.spend(spend_points, label):
			hud.set_hint("Not enough points.")
			return
	Save.set_chore_state(chore_id, "paid")
	if points > 0:
		Save.earn(points, label)
	hud.set_points(Save.points())
	if spend_points > 0:
		hud.popup_spend(spend_points)
	done_cb.call()
	hud.popup("+%d" % points if points > 0 else "Done")
	hud.set_hint(label.capitalize() + " done!")
	Sfx.play("points")

func _on_gutters_pressed() -> void:
	if Save.chore_state(GUTTERS_CHORE) == "paid":
		return
	Sfx.play("tap")
	Save.set_chore_state(GUTTERS_CHORE, "paid")
	Save.earn(YARD_POINTS, "clean gutters")
	hud.set_points(Save.points())
	hud.set_gutters_done()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("The gutters are clean!")
	Sfx.play("points")

func _on_fire_pressed() -> void:
	if Save.chore_state(FIRE_CHORE) == "paid":
		return
	Sfx.play("tap")
	Save.set_chore_state(FIRE_CHORE, "paid")
	Save.earn(YARD_POINTS, "put out fire")
	hud.set_points(Save.points())
	hud.set_fire_done()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("The fire is out!")
	Sfx.play("points")

func _on_repair_pressed() -> void:
	if Save.chore_state(REPAIR_CHORE) == "paid":
		return
	Sfx.play("tap")
	Save.set_chore_state(REPAIR_CHORE, "paid")
	Save.earn(YARD_POINTS, "repair house")
	hud.set_points(Save.points())
	hud.set_repair_done()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("The house is repaired!")
	Sfx.play("points")

func _on_trash_pressed() -> void:
	if Save.chore_state(TRASH_CHORE) == "paid":
		return
	Sfx.play("tap")
	Save.set_chore_state(TRASH_CHORE, "paid")
	Save.earn(YARD_POINTS, "take out trash")
	hud.set_points(Save.points())
	hud.set_trash_done()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("The trash is out!")
	Sfx.play("points")

func _on_dishes_pressed() -> void:
	if Save.chore_state(DISHES_CHORE) == "paid":
		return
	Sfx.play("tap")
	Save.set_chore_state(DISHES_CHORE, "paid")
	Save.earn(YARD_POINTS, "wash dishes")
	hud.set_points(Save.points())
	hud.set_dishes_done()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("The dishes are clean!")
	Sfx.play("points")

func _on_sweepfloor_pressed() -> void:
	if Save.chore_state(SWEEP_FLOOR_CHORE) == "paid":
		return
	Sfx.play("tap")
	Save.set_chore_state(SWEEP_FLOOR_CHORE, "paid")
	Save.earn(YARD_POINTS, "sweep floor")
	hud.set_points(Save.points())
	hud.set_sweepfloor_done()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("The floor is swept!")
	Sfx.play("points")

func _on_dust_pressed() -> void:
	if Save.chore_state(DUST_CHORE) == "paid":
		return
	Sfx.play("tap")
	Save.set_chore_state(DUST_CHORE, "paid")
	Save.earn(YARD_POINTS, "dust furniture")
	hud.set_points(Save.points())
	hud.set_dust_done()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("The dust is gone!")
	Sfx.play("points")

func _on_makebed_pressed() -> void:
	if Save.chore_state(MAKE_BED_CHORE) == "paid":
		return
	Sfx.play("tap")
	Save.set_chore_state(MAKE_BED_CHORE, "paid")
	Save.earn(YARD_POINTS, "make the bed")
	hud.set_points(Save.points())
	hud.set_makebed_done()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("The bed is made!")
	Sfx.play("points")

func _on_simple_chore_pressed(id: String) -> void:
	if Save.chore_state(id) == "paid":
		return
	# Determine points and spend.
	var points := YARD_POINTS
	var spend := 0
	var label := id.replace("_", " ")
	if id.begins_with("buy_"):
		points = 0
		spend = 5
	elif id.begins_with("sell_") or id == "sell_stall":
		points = YARD_POINTS * 2
	elif id.begins_with("feed_") or id == "wash_dog" or id == "play_pet" or id == "pet_cat" or id == "clean_litter" or id == "walk_dog" or id == "clean_fish_tank" or id == "shear_sheep" or id == "brush_horse" or id == "collect_manure" or id == "collect_truffles" or id == "collect_eggs" or id == "milk_cow":
		points = 0
	Sfx.play("tap")
	if spend > 0:
		if not Save.spend(spend, label):
			hud.set_hint("Not enough points.")
			return
	Save.set_chore_state(id, "paid")
	if points > 0:
		Save.earn(points, label)
	hud.set_points(Save.points())
	if spend > 0:
		hud.popup_spend(spend)
	hud.set_simple_done(id)
	hud.popup("+%d" % points if points > 0 else "Done")
	hud.set_hint(label.capitalize() + " done!")
	Sfx.play("points")

func _on_plantflowers_pressed() -> void:
	_plant_thing(PLANT_FLOWERS_CHORE, "flowers", 5, hud.set_plantflowers_done)
## Water the plants: pick up the can, then walk to each tree, bush and flower
## bed. Each plant goes a darker green and a little shake shows the water.
func _on_watertrees_pressed() -> void:
	if Save.chore_state(WATER_TREES_CHORE) == "paid" or watering_plants:
		return
	var cells := _plant_cells()
	if cells.is_empty():
		Sfx.play("tap")
		hud.set_hint("Plant a tree, a bush or flowers first.")
		return
	Sfx.play("tap")
	_stop_busy_chores()
	watering_plants = true
	player.set_watering(true)
	hud.set_watertrees_busy(float(plants_watered.size()) / float(cells.size()))
	hud.set_hint("Walk to the plants and water them.")

## Every cell that holds a tree, a bush or a flower bed.
func _plant_cells() -> Array:
	var cells: Array = []
	for cell in prop_ids:
		if PLANT_IDS.has(str(prop_ids[cell])):
			cells.append(cell)
	cells.sort()
	return cells

func _water_plant_look(node: Node3D) -> void:
	if node == null:
		return
	var t := create_tween()
	node.scale = Vector3.ONE
	t.tween_property(node, "scale", Vector3(1.06, 0.94, 1.06), 0.10)
	t.tween_property(node, "scale", Vector3.ONE, 0.20)
	for child in node.get_children():
		var mesh := child as MeshInstance3D
		if mesh == null:
			continue
		var mat := mesh.material_override as StandardMaterial3D
		if mat == null:
			continue
		if not mesh.has_meta("dry_color"):
			mesh.set_meta("dry_color", mat.albedo_color)
		mesh.material_override = _material((mesh.get_meta("dry_color") as Color).darkened(0.16))

## Put the plants back to their dry look, at the start of a new day.
func _restore_plant_looks() -> void:
	for cell in prop_nodes:
		var node: Node = prop_nodes[cell]
		if node == null:
			continue
		for child in node.get_children():
			var mesh := child as MeshInstance3D
			if mesh != null and mesh.has_meta("dry_color"):
				mesh.material_override = _material(mesh.get_meta("dry_color"))

func _finish_plant_water() -> void:
	watering_plants = false
	if player != null:
		player.set_watering(false)
	Save.set_chore_state(WATER_TREES_CHORE, "paid")
	Save.earn(YARD_POINTS, "water the plants")
	hud.set_points(Save.points())
	hud.set_watertrees_done()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("The plants have had a drink!")
	Sfx.play("points")
func _on_compostplants_pressed() -> void:
	_start_garden_job(COMPOST_PLANTS_CHORE)
func _on_plantveg_pressed() -> void:
	_plant_thing(PLANT_VEG_CHORE, "vegplot", 5, hud.set_plantveg_done)
func _on_watervedg_pressed() -> void:
	_start_garden_job(WATER_VEG_CHORE)
func _on_compostveg_pressed() -> void:
	_start_garden_job(COMPOST_VEG_CHORE)
func _on_harvestveg_pressed() -> void:
	_start_garden_job(HARVEST_VEG_CHORE)
func _on_storeveg_pressed() -> void:
	_start_garden_job(STORE_VEG_CHORE)
func _on_sellveg_pressed() -> void:
	_instant_chore(SELL_VEG_CHORE, hud.set_sellveg_done, "sell veg", YARD_POINTS * 2, 0)
func _on_planttree_pressed() -> void:
	_plant_thing(PLANT_TREE_CHORE, "tree", 10, hud.set_planttree_done)
func _on_prunebushes_pressed() -> void:
	_start_garden_job(PRUNE_BUSHES_CHORE)
func _on_harvestflowers_pressed() -> void:
	_start_garden_job(HARVEST_FLOWERS_CHORE)

## Every cell that holds one of these props.
func _cells_of(ids: Array) -> Array:
	var cells: Array = []
	for cell in prop_ids:
		if ids.has(str(prop_ids[cell])):
			cells.append(cell)
	cells.sort()
	return cells

## A garden chore: put a tool in the child's hands, then walk to each plant.
func _start_garden_job(chore_id: String) -> bool:
	if Save.chore_state(chore_id) == "paid":
		return false
	if garden_chore != "" or watering_plants:
		return false
	var job: Array = GARDEN_JOBS.get(chore_id, [])
	if job.is_empty():
		return false
	var cells := _cells_of([job[0]])
	if cells.is_empty():
		Sfx.play("tap")
		hud.set_hint("You need a %s first." % str(job[0]))
		return false
	Sfx.play("tap")
	_stop_busy_chores()
	garden_chore = chore_id
	garden_tool = str(job[1])
	garden_cells = cells
	garden_done = {}
	player.set_tool(garden_tool)
	_hud_garden_busy(chore_id, 0.0)
	hud.set_hint(str(job[2]))
	return true

## The plant answers the tool: water makes it darker, a cut or a pick makes it
## shake, compost makes it hop.
func _garden_look(chore_id: String, plant: Node3D) -> void:
	match chore_id:
		WATER_VEG_CHORE:
			_water_plant_look(plant)
			return
		COMPOST_PLANTS_CHORE, COMPOST_VEG_CHORE:
			_add_compost_mark(plant)
		PRUNE_BUSHES_CHORE:
			# A cut bush is smaller and rounder.
			var pt := create_tween()
			pt.tween_property(plant, "scale", Vector3(0.82, 0.82, 0.82), 0.25)
			return
		HARVEST_FLOWERS_CHORE, HARVEST_VEG_CHORE:
			_pick_top(plant)
			return
	var t := create_tween()
	plant.scale = Vector3.ONE
	t.tween_property(plant, "scale", Vector3(1.08, 0.92, 1.08), 0.10)
	t.tween_property(plant, "scale", Vector3.ONE, 0.20)

## A dark ring of compost on the ground under a plant, so the child sees it.
func _add_compost_mark(plant: Node3D) -> void:
	for mark in compost_marks:
		if is_instance_valid(mark) and (mark as Node3D).position.distance_to(plant.global_position) < 0.6:
			return
	var ring := MeshInstance3D.new()
	var cyl := CylinderMesh.new()
	cyl.top_radius = 1.0
	cyl.bottom_radius = 1.0
	cyl.height = 0.06
	ring.mesh = cyl
	ring.material_override = _material(Color(0.26, 0.18, 0.10))
	ring.position = plant.global_position + Vector3(0, 0.04, 0)
	add_child(ring)
	compost_marks.append(ring)

## Take the top off flowers or a veg plot: the bloom or the crop is picked.
func _pick_top(plant: Node3D) -> void:
	var meshes: Array = []
	for child in plant.get_children():
		if child is MeshInstance3D:
			meshes.append(child)
	if meshes.size() < 2:
		return
	var top: MeshInstance3D = meshes[1]
	top.set_meta("harvested", true)
	var t := create_tween()
	t.tween_property(top, "scale", Vector3(0.1, 0.1, 0.1), 0.25)
	t.tween_callback(func() -> void: top.visible = false)

func _finish_garden_job() -> void:
	var chore := garden_chore
	garden_chore = ""
	garden_cells = []
	garden_done = {}
	player.set_tool("")
	if chore == HARVEST_VEG_CHORE:
		veg_in_basket += 1
	elif chore == STORE_VEG_CHORE:
		veg_in_basket = 0
	Save.set_chore_state(chore, "paid")
	Save.earn(YARD_POINTS, chore.replace("_", " "))
	hud.set_points(Save.points())
	_hud_garden_done(chore)
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("Done!")
	Sfx.play("points")
	_refresh_chore_locks()

func _hud_garden_busy(chore_id: String, ratio: float) -> void:
	match chore_id:
		WATER_VEG_CHORE: hud.set_watervedg_busy(ratio)
		COMPOST_PLANTS_CHORE: hud.set_compostplants_busy(ratio)
		COMPOST_VEG_CHORE: hud.set_compostveg_busy(ratio)
		PRUNE_BUSHES_CHORE: hud.set_prunebushes_busy(ratio)
		HARVEST_FLOWERS_CHORE: hud.set_harvestflowers_busy(ratio)
		HARVEST_VEG_CHORE: hud.set_harvestveg_busy(ratio)
		STORE_VEG_CHORE: hud.set_storeveg_busy(ratio)

func _hud_garden_ready(chore_id: String) -> void:
	match chore_id:
		WATER_VEG_CHORE: hud.set_watervedg_ready()
		COMPOST_PLANTS_CHORE: hud.set_compostplants_ready()
		COMPOST_VEG_CHORE: hud.set_compostveg_ready()
		PRUNE_BUSHES_CHORE: hud.set_prunebushes_ready()
		HARVEST_FLOWERS_CHORE: hud.set_harvestflowers_ready()
		HARVEST_VEG_CHORE: hud.set_harvestveg_ready()
		STORE_VEG_CHORE: hud.set_storeveg_ready()

func _hud_garden_done(chore_id: String) -> void:
	match chore_id:
		WATER_VEG_CHORE: hud.set_watervedg_done()
		COMPOST_PLANTS_CHORE: hud.set_compostplants_done()
		COMPOST_VEG_CHORE: hud.set_compostveg_done()
		PRUNE_BUSHES_CHORE: hud.set_prunebushes_done()
		HARVEST_FLOWERS_CHORE: hud.set_harvestflowers_done()
		HARVEST_VEG_CHORE: hud.set_harvestveg_done()
		STORE_VEG_CHORE: hud.set_storeveg_done()

## Planting: pay for the thing, then it appears on the ground next to the child.
func _plant_thing(chore_id: String, prop_id: String, cost: int, done_cb: Callable) -> void:
	if Save.chore_state(chore_id) == "paid":
		return
	Sfx.play("tap")
	var cell := _free_cell_near_player()
	if cell == Vector2i(999, 999):
		hud.set_hint("No room here. Walk to the yard.")
		return
	if cost > 0 and Save.points() < cost:
		hud.set_hint("You need %d points." % cost)
		return
	if cost > 0 and not Save.spend(cost, "plant a %s" % prop_id):
		hud.set_hint("You need %d points." % cost)
		return
	_stop_busy_chores()
	_place_prop(prop_id, cell, 0)
	Save.add_prop(prop_id, cell, 0)
	Save.set_chore_state(chore_id, "paid")
	Save.earn(YARD_POINTS, chore_id.replace("_", " "))
	hud.set_points(Save.points())
	if cost > 0:
		hud.popup_spend(cost)
	var plant: Node3D = prop_nodes.get(cell)
	if plant != null:
		var t := create_tween()
		plant.scale = Vector3(0.2, 0.2, 0.2)
		t.tween_property(plant, "scale", Vector3.ONE, 0.35)
	done_cb.call()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("It is planted!")
	Sfx.play("place")
	_refresh_chore_locks()

## The first free cell near the child, so a new plant lands where the child is.
func _free_cell_near_player() -> Vector2i:
	var start := _cell_of(player.global_position)
	for radius in range(1, 4):
		for dx in range(-radius, radius + 1):
			for dz in range(-radius, radius + 1):
				var cell := Vector2i(start.x + dx, start.y + dz)
				if _cell_valid(cell):
					return cell
	return Vector2i(999, 999)

func _on_windows_pressed() -> void:
	if Save.chore_state(WINDOWS_CHORE) == "paid" or cleaning:
		return
	Sfx.play("tap")
	cleaning = true
	hud.set_windows_busy()
	hud.set_hint("Walk to the windows. Rub the screen to clean them.")

func _clean_windows() -> void:
	for win in window_meshes:
		win.material_override = _material(WINDOW_CLEAN)
	for i in window_cleaned.size():
		window_cleaned[i] = true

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

func _windows_cleaned_count() -> int:
	var count := 0
	for v in window_cleaned:
		if bool(v):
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

## Day / night cycle. One day is 5 minutes. Dusk starts at 4 minutes.
## At 5 minutes it is dark for 5 seconds, then day starts again.
func _update_day_night(delta: float) -> void:
	day_timer += delta
	var cycle := 305.0
	if day_timer >= cycle:
		day_timer -= cycle
		day_count += 1
		Save.set_day_count(day_count)
		if hud != null:
			hud.set_day(day_count, "day")
		_on_new_day()
	var darkness := 0.0
	var phase := "day"
	if day_timer < 240.0:
		phase = "day"
		darkness = 0.0
	elif day_timer < 300.0:
		phase = "dusk"
		darkness = (day_timer - 240.0) / 60.0 * 0.4
	else:
		phase = "dark"
		darkness = 0.4 + ((day_timer - 300.0) / 5.0) * 0.3
		if darkness > 0.7:
			darkness = 0.7
	if phase != day_phase:
		day_phase = phase
		if hud != null:
			hud.set_day(day_count, phase)
	_apply_day_lighting(darkness)

func _apply_day_lighting(darkness: float) -> void:
	if environment == null or sun_light == null:
		return
	# Dusk goes warm orange / red; night is dark blue but not pitch black.
	var sun_color: Color
	var ambient_color: Color
	var bg_color: Color
	var ambient_energy: float
	var sun_energy: float
	if darkness <= 0.4:
		var t := darkness / 0.4 if darkness > 0.0 else 0.0
		sun_color = Color(1.0, 0.97, 0.9).lerp(Color(1.0, 0.5, 0.2), t)
		ambient_color = Color(0.78, 0.85, 0.95).lerp(Color(0.85, 0.6, 0.45), t)
		bg_color = Color(0.53, 0.78, 0.93).lerp(Color(0.95, 0.6, 0.4), t)
		ambient_energy = lerpf(1.0, 0.85, t)
		sun_energy = lerpf(1.2, 0.9, t)
	else:
		var t := (darkness - 0.4) / 0.3
		if t > 1.0:
			t = 1.0
		sun_color = Color(1.0, 0.5, 0.2).lerp(Color(0.6, 0.65, 0.8), t)
		ambient_color = Color(0.85, 0.6, 0.45).lerp(Color(0.35, 0.4, 0.55), t)
		bg_color = Color(0.95, 0.6, 0.4).lerp(Color(0.18, 0.22, 0.35), t)
		ambient_energy = lerpf(0.85, 0.45, t)
		sun_energy = lerpf(0.9, 0.25, t)
	environment.ambient_light_color = ambient_color
	environment.ambient_light_energy = ambient_energy
	environment.background_color = bg_color
	sun_light.light_energy = sun_energy
	sun_light.light_color = sun_color
	if sky_root != null:
		sky_root.visible = darkness >= 0.55

# Every chore that comes back each day. The day change puts them all to waiting.
const DAILY_CHORES := [
	MOW_CHORE, WINDOWS_CHORE, MOP_CHORE, WATER_LAWN_CHORE, RAKE_LEAVES_CHORE,
	WEED_BEDS_CHORE, SWEEP_PATH_CHORE, PICK_STICKS_CHORE, EDGE_LAWN_CHORE,
	GUTTERS_CHORE, FIRE_CHORE, REPAIR_CHORE, TRASH_CHORE, DISHES_CHORE,
	SWEEP_FLOOR_CHORE, DUST_CHORE, MAKE_BED_CHORE, PLANT_FLOWERS_CHORE,
	WATER_TREES_CHORE, COMPOST_PLANTS_CHORE, PLANT_VEG_CHORE, WATER_VEG_CHORE,
	COMPOST_VEG_CHORE, HARVEST_VEG_CHORE, STORE_VEG_CHORE, SELL_VEG_CHORE,
	PLANT_TREE_CHORE, PRUNE_BUSHES_CHORE, HARVEST_FLOWERS_CHORE,
]

## Called when the day counter ticks over. The world answers the child: the
## grass grows back, the windows get dirty and every daily chore comes back.
func _on_new_day() -> void:
	# Stop every chore in progress.
	_stop_busy_chores()
	cleaning = false
	if player != null:
		player.set_mowing(false)
		player.set_mopping(false)
	# The yard starts again: no cut tiles, no wet tiles, no leaves, weeds or
	# sticks left over from the day before.
	Save.world["lawn"] = []
	Save.world["mopped"] = []
	Save.world["watered"] = []
	Save.world["raked"] = []
	Save.world["weeded"] = 0
	Save.world["sticks"] = 0
	Save.world["swept"] = []
	Save.world["edged"] = []
	plants_watered.clear()
	_restore_plant_looks()
	var ids: Array = DAILY_CHORES.duplicate()
	if hud != null:
		for c in hud.simple_chores:
			ids.append(str(c.get("id", "")))
	Save.reset_chores(ids)
	# The world answers the child.
	_reset_yard_visuals()
	_restore_floor()
	for win in window_meshes:
		win.material_override = _material(WINDOW_DIRTY)
	for i in window_cleaned.size():
		window_cleaned[i] = false
	if hud != null:
		_refresh_chores()
		hud.popup("Day %d" % day_count)
		hud.set_hint("A new day! The chores are back.")
		Sfx.play("points")

## Put every lawn tile back to tall grass, and take away the leaves, the weeds
## and the sticks. Called at the start of a new day.
func _reset_yard_visuals() -> void:
	for cx in lawn_cols:
		for cz in lawn_rows:
			var cell := Vector2i(cx, cz)
			var tile: MeshInstance3D = lawn_tiles.get(cell)
			if tile != null:
				tile.material_override = _material(Color(0.36, 0.66, 0.28))
			for tuft in lawn_tufts.get(cell, []):
				tuft.visible = true
	for cell in lawn_leaves:
		for leaf in lawn_leaves[cell]:
			if is_instance_valid(leaf):
				leaf.queue_free()
	lawn_leaves.clear()
	for w in weed_targets:
		if is_instance_valid(w):
			w.queue_free()
	weed_targets.clear()
	for s in stick_targets:
		if is_instance_valid(s):
			s.queue_free()
	stick_targets.clear()
	# The path goes dusty and the lawn edge goes shaggy again.
	for cell in path_tiles:
		var tile: MeshInstance3D = path_tiles[cell]
		if tile != null:
			tile.material_override = _material(PATH_DIRTY)
	for cell in edge_strips:
		for strip in edge_strips[cell]:
			if is_instance_valid(strip):
				(strip as MeshInstance3D).material_override = _material(EDGE_DULL)
	_reset_plant_visuals()

## Plants go back to their new look: no compost ring, no cut bush, no picked
## flowers or veg.
func _reset_plant_visuals() -> void:
	for cell in prop_nodes:
		var node: Node3D = prop_nodes[cell]
		if node == null:
			continue
		node.scale = Vector3.ONE
		for child in node.get_children():
			var mesh := child as MeshInstance3D
			if mesh != null and mesh.has_meta("harvested"):
				mesh.visible = true
				mesh.scale = Vector3.ONE
	for mark in compost_marks:
		if is_instance_valid(mark):
			mark.queue_free()
	compost_marks.clear()

## Bring the weeds and the sticks back after a reload, minus the ones the child
## already picked, so a chore can be finished over more than one sitting.
func _restore_yard_targets() -> void:
	if Save.chore_state(WEED_BEDS_CHORE) != "paid" and Save.weeded_count() < BED_CELLS.size():
		_spawn_weeds()
		var picked := mini(Save.weeded_count(), weed_targets.size())
		for i in picked:
			weed_targets[weed_targets.size() - 1 - i].visible = false
	if Save.chore_state(PICK_STICKS_CHORE) != "paid" and Save.sticks_count() < 6:
		_spawn_sticks()
		var picked := mini(Save.sticks_count(), stick_targets.size())
		for i in picked:
			stick_targets[stick_targets.size() - 1 - i].visible = false

func _process(delta: float) -> void:
	if player == null or camera == null:
		return
	_update_day_night(delta)
	_update_bubbles(delta)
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

	if watering:
		var p := player.global_position
		var cx := int(floor((p.x - lawn_x) / lawn_cell))
		var cz := int(floor((p.z - lawn_z) / lawn_cell))
		var changed := false
		for step in [Vector2i(0, 0), Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
			changed = _water_cell(Vector2i(cx, cz) + step) or changed
		if changed:
			Sfx.play("mop")
		if _watered_count() >= _lawn_total():
			_finish_water()

	if garden_chore != "":
		var sp := player.global_position
		var hit := false
		for cell in garden_cells:
			if garden_done.has(cell):
				continue
			var plant: Node3D = prop_nodes.get(cell)
			if plant == null:
				continue
			if sp.distance_to(plant.global_position) <= 2.6:
				garden_done[cell] = true
				_garden_look(garden_chore, plant)
				hit = true
		if hit:
			Sfx.play("mop")
			_hud_garden_busy(garden_chore, float(garden_done.size()) / float(maxi(garden_cells.size(), 1)))
		if garden_done.size() >= garden_cells.size():
			_finish_garden_job()

	if watering_plants:
		var pp := player.global_position
		var cells := _plant_cells()
		var changed := false
		for cell in cells:
			if plants_watered.has(cell):
				continue
			var node: Node3D = prop_nodes.get(cell)
			if node == null:
				continue
			if pp.distance_to(node.global_position) <= 2.6:
				plants_watered[cell] = true
				_water_plant_look(node)
				changed = true
		if changed:
			Sfx.play("mop")
			hud.set_watertrees_busy(float(plants_watered.size()) / float(maxi(cells.size(), 1)))
		if not cells.is_empty() and plants_watered.size() >= cells.size():
			_finish_plant_water()

	if raking:
		var p := player.global_position
		var cx := int(floor((p.x - lawn_x) / lawn_cell))
		var cz := int(floor((p.z - lawn_z) / lawn_cell))
		var changed := false
		for step in [Vector2i(0, 0), Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
			changed = _rake_cell(Vector2i(cx, cz) + step) or changed
		if changed:
			Sfx.play("cut")
		if _raked_count() >= _lawn_total():
			_finish_rake()

	if sweeping:
		var p := player.global_position
		var changed := false
		for cell in _path_cells():
			var wx := lawn_x + cell.x * lawn_cell + lawn_cell * 0.5
			var wz := lawn_z + cell.y * lawn_cell + lawn_cell * 0.5
			if p.distance_to(Vector3(wx, 0, wz)) <= lawn_cell * 0.9:
				changed = _sweep_cell(cell) or changed
		if changed:
			Sfx.play("mop")
		if _swept_count() >= _path_cells().size():
			_finish_sweep()

	if edging:
		var p := player.global_position
		var changed := false
		for cell in _edge_cells():
			var wx := lawn_x + cell.x * lawn_cell + lawn_cell * 0.5
			var wz := lawn_z + cell.y * lawn_cell + lawn_cell * 0.5
			if p.distance_to(Vector3(wx, 0, wz)) <= lawn_cell * 0.9:
				changed = _edge_cell(cell) or changed
		if changed:
			Sfx.play("cut")
		if _edged_count() >= _edge_cells().size():
			_finish_edge()

	if cleaning:
		var p := player.global_position
		var changed := false
		for i in window_meshes.size():
			if window_cleaned.size() <= i or window_cleaned[i]:
				continue
			var win: MeshInstance3D = window_meshes[i]
			if win == null:
				continue
			if p.distance_to(win.global_position) <= 2.6:
				_wash_window(i)
				changed = true
		if changed:
			hud.set_windows_busy(float(_windows_cleaned_count()) / float(maxi(window_meshes.size(), 1)))
		if window_meshes.size() > 0 and _windows_cleaned_count() >= window_meshes.size():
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

# --- yard chore helpers ------------------------------------------------------

func _lawn_count_saved(saved_list: Array) -> int:
	return saved_list.size()

func _watered_count() -> int:
	return Save.world["watered"].size()

func _water_cell(cell: Vector2i) -> bool:
	if cell.x < 0 or cell.x >= lawn_cols or cell.y < 0 or cell.y >= lawn_rows:
		return false
	if Save.is_watered(cell):
		return false
	Save.set_watered(cell)
	_wet_tile(cell)
	hud.set_watering(float(_watered_count()) / float(_lawn_total()))
	return true

func _wet_tile(cell: Vector2i) -> void:
	var tile: MeshInstance3D = lawn_tiles.get(cell)
	if tile != null:
		# Wet grass reads as a much darker green than dry grass.
		tile.material_override = _material(Color(0.20, 0.42, 0.24))

func _restore_watered() -> void:
	for cx in lawn_cols:
		for cz in lawn_rows:
			var cell := Vector2i(cx, cz)
			if Save.is_watered(cell):
				_wet_tile(cell)

func _finish_water() -> void:
	watering = false
	Save.set_chore_state(WATER_LAWN_CHORE, "paid")
	Save.earn(YARD_POINTS, "water the lawn")
	hud.set_points(Save.points())
	hud.set_water_done()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("The lawn is watered!")
	Sfx.play("points")

func _raked_count() -> int:
	return Save.world["raked"].size()

func _rake_cell(cell: Vector2i) -> bool:
	if cell.x < 0 or cell.x >= lawn_cols or cell.y < 0 or cell.y >= lawn_rows:
		return false
	if Save.is_raked(cell):
		return false
	Save.set_raked(cell)
	_clear_leaves(cell)
	hud.set_raking(float(_raked_count()) / float(_lawn_total()))
	return true

func _clear_leaves(cell: Vector2i) -> void:
	for leaf in lawn_leaves.get(cell, []):
		leaf.visible = false

func _spawn_leaves() -> void:
	if lawn_leaves.size() > 0:
		return
	for cx in lawn_cols:
		for cz in lawn_rows:
			var cell := Vector2i(cx, cz)
			var leaves: Array = []
			for i in 3:
				var m := MeshInstance3D.new()
				var sm := SphereMesh.new()
				sm.radius = 0.12; sm.height = 0.12
				m.mesh = sm
				m.material_override = _material(Color(0.7, 0.5, 0.2))
				# Leaves sit on the lawn tile itself, not on the world grid.
				m.position = Vector3(lawn_x + (cx + 0.5) * lawn_cell + randf_range(-1.0, 1.0), 0.08,
					lawn_z + (cz + 0.5) * lawn_cell + randf_range(-1.0, 1.0))
				add_child(m)
				leaves.append(m)
			lawn_leaves[cell] = leaves

func _finish_rake() -> void:
	raking = false
	Save.set_chore_state(RAKE_LEAVES_CHORE, "paid")
	Save.earn(YARD_POINTS, "rake leaves")
	hud.set_points(Save.points())
	hud.set_rake_done()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("The leaves are raked!")
	Sfx.play("points")

# weed targets
## Weeds grow on the garden beds, one per bed cell, so the child can see where
## to pull them.
func _spawn_weeds() -> void:
	if weed_targets.size() > 0:
		return
	var cells: Array = []
	for cell in BED_CELLS:
		if cell.x < lawn_cols and cell.y < lawn_rows:
			cells.append(cell)
	weed_total = maxi(cells.size(), 1)
	for cell in cells:
		var m := MeshInstance3D.new()
		var cm := CylinderMesh.new()
		cm.top_radius = 0.18; cm.bottom_radius = 0.06; cm.height = 0.5
		m.mesh = cm
		m.material_override = _material(Color(0.32, 0.66, 0.22))
		m.position = Vector3(
			lawn_x + (cell.x + 0.5) * lawn_cell + randf_range(-0.7, 0.7), 0.25,
			lawn_z + (cell.y + 0.5) * lawn_cell + randf_range(-0.7, 0.7))
		m.set_meta("weed", true)
		add_child(m)
		weed_targets.append(m)

func _weed_tap(target: Node3D) -> void:
	if not weeding:
		return
	if not weed_targets.has(target):
		return
	target.visible = false
	weed_targets.erase(target)
	Save.set_weeded(Save.weeded_count() + 1)
	hud.set_weeding(float(Save.weeded_count()) / float(maxi(weed_total, 1)))
	Sfx.play("tap")
	if Save.weeded_count() >= weed_total:
		_finish_weed()

func _finish_weed() -> void:
	weeding = false
	Save.set_chore_state(WEED_BEDS_CHORE, "paid")
	Save.earn(YARD_POINTS, "weed beds")
	hud.set_points(Save.points())
	hud.set_weed_done()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("The beds are weeded!")
	Sfx.play("points")

# sweep path
## The path is its own strip in front of the lawn, so mowing and watering the
## grass never hide under it. Row -1 means "one cell in front".
func _path_cells() -> Array[Vector2i]:
	var cells: Array[Vector2i] = []
	for cx in lawn_cols:
		cells.append(Vector2i(cx, -1))
	return cells

func _swept_count() -> int:
	return Save.world["swept"].size()

func _sweep_cell(cell: Vector2i) -> bool:
	if Save.is_swept(cell):
		return false
	Save.set_swept(cell)
	var tile: MeshInstance3D = path_tiles.get(cell)
	if tile != null:
		tile.material_override = _material(PATH_CLEAN)
	hud.set_sweeping(float(_swept_count()) / float(maxi(_path_cells().size(), 1)))
	return true

func _finish_sweep() -> void:
	sweeping = false
	Save.set_chore_state(SWEEP_PATH_CHORE, "paid")
	Save.earn(YARD_POINTS, "sweep path")
	hud.set_points(Save.points())
	hud.set_sweep_done()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("The path is swept!")
	Sfx.play("points")

# pick sticks
func _spawn_sticks() -> void:
	if stick_targets.size() > 0:
		return
	for i in 6:
		var m := MeshInstance3D.new()
		var bm := BoxMesh.new()
		bm.size = Vector3(0.9, 0.12, 0.12)
		m.mesh = bm
		m.material_override = _material(Color(0.5, 0.35, 0.2))
		var cx := randi() % lawn_cols
		var cz := randi() % lawn_rows
		m.position = Vector3(lawn_x + (cx + 0.5) * lawn_cell, 0.05, lawn_z + (cz + 0.5) * lawn_cell)
		m.set_meta("stick", true)
		add_child(m)
		stick_targets.append(m)

func _stick_tap(target: Node3D) -> void:
	if not picking:
		return
	if not stick_targets.has(target):
		return
	target.visible = false
	stick_targets.erase(target)
	Save.set_sticks(Save.sticks_count() + 1)
	hud.set_picking(float(Save.sticks_count()) / float(maxi(6, 1)))
	Sfx.play("tap")
	if Save.sticks_count() >= 6:
		_finish_pick()

func _finish_pick() -> void:
	picking = false
	Save.set_chore_state(PICK_STICKS_CHORE, "paid")
	Save.earn(YARD_POINTS, "pick up sticks")
	hud.set_points(Save.points())
	hud.set_pick_done()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("The sticks are gone!")
	Sfx.play("points")

# edge lawn
func _edge_cells() -> Array[Vector2i]:
	var cells: Array[Vector2i] = []
	for cx in lawn_cols:
		cells.append(Vector2i(cx, 0))
		cells.append(Vector2i(cx, lawn_rows - 1))
	for cz in lawn_rows:
		cells.append(Vector2i(0, cz))
		cells.append(Vector2i(lawn_cols - 1, cz))
	# dedup
	var seen := {}
	var out: Array[Vector2i] = []
	for c in cells:
		var key := "%d,%d" % [c.x, c.y]
		if seen.has(key):
			continue
		seen[key] = true
		out.append(c)
	return out

func _edged_count() -> int:
	return Save.world["edged"].size()

func _edge_cell(cell: Vector2i) -> bool:
	if Save.is_edged(cell):
		return false
	Save.set_edged(cell)
	for strip in edge_strips.get(cell, []):
		if is_instance_valid(strip):
			(strip as MeshInstance3D).material_override = _material(EDGE_NEAT)
	hud.set_edging(float(_edged_count()) / float(maxi(_edge_cells().size(), 1)))
	return true

func _finish_edge() -> void:
	edging = false
	Save.set_chore_state(EDGE_LAWN_CHORE, "paid")
	Save.earn(YARD_POINTS, "edge the lawn")
	hud.set_points(Save.points())
	hud.set_edge_done()
	hud.popup("+%d" % YARD_POINTS)
	hud.set_hint("The edge is done!")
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

# --- job bubbles ---------------------------------------------------------

## A point on the lawn, lifted so a picture floats over the grass.
func _lawn_point(cell: Vector2i, lift: float) -> Vector3:
	return Vector3(lawn_x + (cell.x + 0.5) * lawn_cell, lift, lawn_z + (cell.y + 0.5) * lawn_cell)

## The jobs that show a picture in the world: the key, the chore, the picture
## and the place. A job with no place yet (no plant, no window) gets none.
func _bubble_specs() -> Array:
	var out: Array = []
	out.append({"key": "mow", "chore": MOW_CHORE, "name": "Mow the lawn", "pos": _lawn_point(Vector2i(1, 1), 1.7)})
	out.append({"key": "water_lawn", "chore": WATER_LAWN_CHORE, "name": "Water the lawn", "pos": _lawn_point(Vector2i(3, 1), 1.7)})
	out.append({"key": "rake", "chore": RAKE_LEAVES_CHORE, "name": "Rake leaves", "pos": _lawn_point(Vector2i(1, 2), 1.7)})
	out.append({"key": "sweep", "chore": SWEEP_PATH_CHORE, "name": "Sweep path", "pos": _lawn_point(Vector2i(3, -1), 1.7)})
	out.append({"key": "edge", "chore": EDGE_LAWN_CHORE, "name": "Edge the lawn", "pos": _lawn_point(Vector2i(0, 2), 1.7)})
	out.append({"key": "sticks", "chore": PICK_STICKS_CHORE, "name": "Pick up sticks", "pos": _lawn_point(Vector2i(4, 2), 1.7)})
	out.append({"key": "weed", "chore": WEED_BEDS_CHORE, "name": "Weed beds", "pos": _lawn_point(BED_CELLS[0], 2.0)})
	if window_meshes.size() > 0 and window_meshes[0] != null:
		var wp: Vector3 = (window_meshes[0] as MeshInstance3D).global_position
		out.append({"key": "windows", "chore": WINDOWS_CHORE, "name": "Windows", "pos": wp + Vector3(0, 1.5, 0)})
	out.append({"key": "mop", "chore": MOP_CHORE, "name": "Mop the floor", "pos": Vector3(0, 2.1, house_z + half_d - 1.2)})
	# Garden jobs sit over the first plant of the right kind.
	var veg := _cells_of(["vegplot"])
	if not veg.is_empty():
		var vp: Vector3 = (prop_nodes[veg[0]] as Node3D).global_position
		# Three jobs sit on one plot, so they stand side by side, not on top.
		out.append({"key": "water_veg", "chore": WATER_VEG_CHORE, "name": "Water veg", "pos": vp + Vector3(-1.4, 2.3, 0)})
		out.append({"key": "compost_veg", "chore": COMPOST_VEG_CHORE, "name": "Compost veg", "pos": vp + Vector3(0, 2.5, 0)})
		out.append({"key": "harvest_veg", "chore": HARVEST_VEG_CHORE, "name": "Harvest veg", "pos": vp + Vector3(1.4, 2.3, 0)})
	var plants := _cells_of(["tree", "bush", "flowers"])
	if not plants.is_empty():
		var pp: Vector3 = (prop_nodes[plants[0]] as Node3D).global_position
		out.append({"key": "water_trees", "chore": WATER_TREES_CHORE, "name": "Water trees", "pos": pp + Vector3(-1.4, 2.5, 0)})
		out.append({"key": "compost_plants", "chore": COMPOST_PLANTS_CHORE, "name": "Compost plants", "pos": pp + Vector3(1.4, 2.5, 0)})
	var bushes := _cells_of(["bush"])
	if not bushes.is_empty():
		var bp: Vector3 = (prop_nodes[bushes[0]] as Node3D).global_position
		out.append({"key": "prune", "chore": PRUNE_BUSHES_CHORE, "name": "Prune bushes", "pos": bp + Vector3(0, 2.2, 0)})
	var blooms := _cells_of(["flowers"])
	if not blooms.is_empty():
		var fp: Vector3 = (prop_nodes[blooms[0]] as Node3D).global_position
		out.append({"key": "harvest_flowers", "chore": HARVEST_FLOWERS_CHORE, "name": "Harvest flowers", "pos": fp + Vector3(0, 2.2, 0)})
	return out

## A soft white disc, so a picture reads on grass, on a wall and on a roof.
func _disc_texture() -> ImageTexture:
	if _disc_cache != null:
		return _disc_cache
	var n := 64
	var img := Image.create(n, n, false, Image.FORMAT_RGBA8)
	var c := Vector2(n * 0.5, n * 0.5)
	var r := n * 0.5 - 1.0
	for y in n:
		for x in n:
			var d := Vector2(x + 0.5, y + 0.5).distance_to(c)
			var a := clampf((r - d) / 3.0, 0.0, 1.0)
			img.set_pixel(x, y, Color(1.0, 0.99, 0.94, a * 0.95))
	_disc_cache = ImageTexture.create_from_image(img)
	return _disc_cache

func _make_bubble(spec: Dictionary) -> Node3D:
	var root := Node3D.new()
	root.position = spec["pos"]
	root.set_meta("base_y", float((spec["pos"] as Vector3).y))
	root.set_meta("chore", str(spec["chore"]))
	root.set_meta("name", str(spec["name"]))
	add_child(root)
	var tex: Texture2D = hud.icon_for_chore(str(spec["name"]))
	if tex == null:
		return root
	var disc := Sprite3D.new()
	disc.texture = _disc_texture()
	disc.pixel_size = 0.023
	disc.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	disc.no_depth_test = true
	disc.shaded = false
	disc.render_priority = 2
	root.add_child(disc)
	var icon := Sprite3D.new()
	icon.texture = tex
	icon.pixel_size = 0.016
	icon.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	icon.no_depth_test = true
	icon.shaded = false
	icon.render_priority = 3
	root.add_child(icon)
	var area := Area3D.new()
	area.set_meta("bubble", str(spec["key"]))
	area.monitoring = false
	var shape := CollisionShape3D.new()
	var sphere := SphereShape3D.new()
	sphere.radius = 1.0
	shape.shape = sphere
	area.add_child(shape)
	root.add_child(area)
	return root

## Build the bubbles again from the world: a plant placed or removed changes
## where the garden pictures sit.
func _refresh_task_bubbles() -> void:
	if hud == null or player == null or not bubbles_on:
		return
	for key in task_bubbles:
		var old: Node3D = task_bubbles[key]
		if is_instance_valid(old):
			old.queue_free()
	task_bubbles.clear()
	for spec in _bubble_specs():
		task_bubbles[str(spec["key"])] = _make_bubble(spec)
	_sync_bubbles()

## A job is running: the child holds a tool and is doing something.
func _job_running() -> bool:
	return mowing or watering or raking or weeding or sweeping or picking or edging or cleaning or mopping or garden_chore != "" or watering_plants

## Show a bubble only when its job can be started now: no other job runs, the
## job is not done, and the thing it needs is owned.
func _sync_bubbles() -> void:
	var locks := _chore_locks()
	var idle := not _job_running() and not build_mode
	for key in task_bubbles:
		var node: Node3D = task_bubbles[key]
		if not is_instance_valid(node):
			continue
		var chore := str(node.get_meta("chore"))
		var name := str(node.get_meta("name"))
		var show := idle and Save.chore_state(chore) != "paid" and not locks.has(name)
		node.visible = show
		for child in node.get_children():
			if child is Area3D:
				(child as Area3D).collision_layer = 1 if show else 0

## Bob the bubbles a little, so a child sees they are there to be tapped.
func _update_bubbles(delta: float) -> void:
	# The first frame is the first time the whole world is there, so the job
	# pictures are built once, then only when a plant comes or goes.
	if not bubbles_on:
		bubbles_on = true
		_refresh_chore_locks()
		return
	_bubble_time += delta
	_sync_bubbles()
	var bob := sin(_bubble_time * 2.2) * 0.09
	for key in task_bubbles:
		var node: Node3D = task_bubbles[key]
		if is_instance_valid(node) and node.visible:
			node.position.y = float(node.get_meta("base_y", node.position.y)) + bob

## A tap on a floating job picture. Returns true when a job was started.
func _bubble_tapped(screen: Vector2) -> bool:
	if _job_running():
		return false
	var from := camera.project_ray_origin(screen)
	var to := from + camera.project_ray_normal(screen) * 80.0
	var query := PhysicsRayQueryParameters3D.create(from, to)
	query.collide_with_areas = true
	query.collide_with_bodies = false
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	if hit.is_empty():
		return false
	var collider: Object = hit["collider"]
	if collider == null or not collider.has_meta("bubble"):
		return false
	_start_bubble_job(str(collider.get_meta("bubble")))
	return true

func _start_bubble_job(key: String) -> void:
	match key:
		"mow": _on_mow_pressed()
		"water_lawn": _on_water_pressed()
		"rake": _on_rake_pressed()
		"sweep": _on_sweep_pressed()
		"edge": _on_edge_pressed()
		"sticks": _on_pick_pressed()
		"weed": _on_weed_pressed()
		"windows": _on_windows_pressed()
		"mop": _on_mop_pressed()
		"water_veg": _start_garden_job(WATER_VEG_CHORE)
		"compost_veg": _start_garden_job(COMPOST_VEG_CHORE)
		"harvest_veg": _start_garden_job(HARVEST_VEG_CHORE)
		"water_trees": _on_watertrees_pressed()
		"compost_plants": _on_compostplants_pressed()
		"prune": _on_prunebushes_pressed()
		"harvest_flowers": _on_harvestflowers_pressed()
	_sync_bubbles()

## A finger moved this far. Enough small steps make one step of the job.
func _rub_add(distance: float) -> void:
	if not _job_running() or selected_id != "" or deleting or build_mode:
		_rub_moved = 0.0
		return
	_rub_moved += absf(distance)
	while _rub_moved >= RUB_STEP:
		_rub_moved -= RUB_STEP
		_rub_tick()

## One small step of the running job, at the nearest place. A rub of the
## finger on the screen calls this, so the child does the work by hand.
func _rub_tick() -> void:
	var p := player.global_position
	if mowing or watering or raking:
		var cx := int(floor((p.x - lawn_x) / lawn_cell))
		var cz := int(floor((p.z - lawn_z) / lawn_cell))
		var did := false
		for step: Vector2i in [Vector2i(0, 0), Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
			var cell := Vector2i(cx, cz) + step
			if mowing:
				did = _mow_cell(cell) or did
			elif watering:
				did = _water_cell(cell) or did
			else:
				did = _rake_cell(cell) or did
		if did:
			Sfx.play("cut" if not watering else "mop")
		return
	if sweeping:
		for cell in _path_cells():
			if p.distance_to(_lawn_point(cell, 0.0)) <= 3.2 and _sweep_cell(cell):
				Sfx.play("mop")
				return
		return
	if edging:
		for cell in _edge_cells():
			if p.distance_to(_lawn_point(cell, 0.0)) <= 3.2 and _edge_cell(cell):
				Sfx.play("cut")
				return
		return
	if weeding:
		for t in weed_targets:
			if is_instance_valid(t) and t.visible and p.distance_to(t.global_position) <= 3.0:
				_weed_tap(t)
				Sfx.play("mop")
				return
		return
	if picking:
		for t in stick_targets:
			if is_instance_valid(t) and t.visible and p.distance_to(t.global_position) <= 3.0:
				_stick_tap(t)
				Sfx.play("mop")
				return
		return
	if cleaning:
		for i in window_meshes.size():
			if window_cleaned.size() <= i or window_cleaned[i]:
				continue
			var win: MeshInstance3D = window_meshes[i]
			if win != null and p.distance_to(win.global_position) <= 3.2:
				_wash_window(i)
				return
		return
	if mopping and inside:
		var fc := _floor_cell_at(p)
		for step in [Vector2i(0, 0), Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
			if _mop_cell(fc + step):
				Sfx.play("mop")
				return
		return
	if garden_chore != "":
		for cell in garden_cells:
			if garden_done.has(cell):
				continue
			var plant: Node3D = prop_nodes.get(cell)
			if plant == null:
				continue
			if p.distance_to(plant.global_position) <= 3.2:
				garden_done[cell] = true
				_garden_look(garden_chore, plant)
				_hud_garden_busy(garden_chore, float(garden_done.size()) / float(maxi(garden_cells.size(), 1)))
				Sfx.play("mop")
				return
		return
	if watering_plants:
		var cells := _plant_cells()
		for cell in cells:
			if plants_watered.has(cell):
				continue
			var node: Node3D = prop_nodes.get(cell)
			if node == null:
				continue
			if p.distance_to(node.global_position) <= 3.2:
				plants_watered[cell] = true
				_water_plant_look(node)
				hud.set_watertrees_busy(float(plants_watered.size()) / float(maxi(cells.size(), 1)))
				Sfx.play("mop")
				return

## Wash one window: the glass turns bright and pops, so the child sees it.
func _wash_window(i: int) -> void:
	var win: MeshInstance3D = window_meshes[i]
	if win == null:
		return
	window_cleaned[i] = true
	win.material_override = _material(WINDOW_CLEAN)
	var t := create_tween()
	win.scale = Vector3.ONE
	t.tween_property(win, "scale", Vector3(1.08, 1.08, 1.0), 0.10)
	t.tween_property(win, "scale", Vector3.ONE, 0.18)
	Sfx.play("mop")
	hud.set_windows_busy(float(_windows_cleaned_count()) / float(maxi(window_meshes.size(), 1)))
