extends Node
## Save data for the slice.
##
## Two files, on purpose (docs/gaps-found.md gap 3):
##   user://world.json   - the yard. Last save wins, per prop.
##   user://wallet.json  - points, as an append-only log. Two devices can merge
##                         the log by id, so a spend is never lost.
## Points are never stored as a number. Points = earns - spends.

const WORLD_PATH := "user://world.json"
const WALLET_PATH := "user://wallet.json"
const VERSION := 5

var world: Dictionary = {}
var wallet: Dictionary = {}

func _ready() -> void:
	load_all()

func load_all() -> void:
	world = _read(WORLD_PATH, _new_world())
	wallet = _read(WALLET_PATH, {"next_id": 1, "log": []})
	if not world.has("props"):
		world["props"] = []
	if not world.has("chores"):
		world["chores"] = []
	if not world.has("lawn"):
		world["lawn"] = []
	if not world.has("mopped"):
		world["mopped"] = []
	if not world.has("first_day"):
		world["first_day"] = false
	if not world.has("layout"):
		world["layout"] = ""
	if not world.has("house"):
		world["house"] = {}
	if not wallet.has("log"):
		wallet["log"] = []
	if not wallet.has("next_id"):
		wallet["next_id"] = 1

func _new_world() -> Dictionary:
	return {
		"version": VERSION,
		"seed": 88213,
		"props": [],
		"chores": [],
		"lawn": [],
		"mopped": [],
		"first_day": false,
		"layout": "",
		"house": {},
	}

func _read(path: String, fallback: Dictionary) -> Dictionary:
	if not FileAccess.file_exists(path):
		return fallback.duplicate(true)
	var f := FileAccess.open(path, FileAccess.READ)
	if f == null:
		return fallback.duplicate(true)
	var parsed: Variant = JSON.parse_string(f.get_as_text())
	f.close()
	if typeof(parsed) != TYPE_DICTIONARY:
		return fallback.duplicate(true)
	return parsed

func save_all() -> void:
	_write(WORLD_PATH, world)
	_write(WALLET_PATH, wallet)

func _write(path: String, data: Dictionary) -> void:
	var f := FileAccess.open(path, FileAccess.WRITE)
	if f == null:
		push_error("Chore World: cannot write " + path)
		return
	f.store_string(JSON.stringify(data, "  "))
	f.close()

## Points = earns - spends, never below zero.
func points() -> int:
	var total := 0
	for entry in wallet["log"]:
		total += int(entry.get("points", 0))
	return maxi(total, 0)

func earn(amount: int, why: String) -> int:
	return _append(amount, why)

func spend(amount: int, why: String) -> bool:
	if points() < amount:
		return false
	_append(-amount, why)
	return true

func _append(amount: int, why: String) -> int:
	var id := int(wallet["next_id"])
	wallet["next_id"] = id + 1
	wallet["log"].append({
		"id": id,
		"points": amount,
		"why": why,
		"at": Time.get_datetime_string_from_system(true),
	})
	save_all()
	return id

# --- chores: waiting, done, paid -------------------------------------------

func chore_state(chore_id: String) -> String:
	for c in world["chores"]:
		if str(c.get("id", "")) == chore_id:
			return str(c.get("state", "waiting"))
	return "waiting"

func set_chore_state(chore_id: String, state: String) -> void:
	for c in world["chores"]:
		if str(c.get("id", "")) == chore_id:
			c["state"] = state
			save_all()
			return
	world["chores"].append({"id": chore_id, "state": state})
	save_all()

# --- the yard ---------------------------------------------------------------

func add_prop(prop_id: String, cell: Vector2i, rot_deg := 0) -> void:
	world["props"].append({"id": prop_id, "x": cell.x, "z": cell.y, "rot": rot_deg})
	save_all()

func remove_prop(cell: Vector2i) -> void:
	for i in range(world["props"].size() - 1, -1, -1):
		var p: Dictionary = world["props"][i]
		if int(p.get("x", 0)) == cell.x and int(p.get("z", 0)) == cell.y:
			world["props"].remove_at(i)
	save_all()

func is_mown(cell: Vector2i) -> bool:
	return world["lawn"].has("%d,%d" % [cell.x, cell.y])

func set_mown(cell: Vector2i) -> void:
	var key := "%d,%d" % [cell.x, cell.y]
	if world["lawn"].has(key):
		return
	world["lawn"].append(key)
	save_all()

func is_mopped(cell: Vector2i) -> bool:
	return world["mopped"].has("%d,%d" % [cell.x, cell.y])

func set_mopped(cell: Vector2i) -> void:
	var key := "%d,%d" % [cell.x, cell.y]
	if world["mopped"].has(key):
		return
	world["mopped"].append(key)
	save_all()

# --- the home layout --------------------------------------------------------

## The house as the adult edited it in build mode. Empty until a change is made;
## the game then uses the layout from data/house.json for the rest.
func house_plan() -> Dictionary:
	var h: Variant = world.get("house", {})
	return h if typeof(h) == TYPE_DICTIONARY else {}

func set_house_plan(d: Dictionary) -> void:
	world["house"] = d.duplicate(true)
	save_all()

func layout() -> String:
	return str(world.get("layout", ""))

## Start again on a new home: a fresh world and the first-day 30 points.
func start_new_home(layout_id: String) -> void:
	world = _new_world()
	world["layout"] = layout_id
	wallet = {"next_id": 1, "log": []}
	save_all()
