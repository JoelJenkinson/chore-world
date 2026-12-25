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
	if not world.has("watered"):
		world["watered"] = []
	if not world.has("raked"):
		world["raked"] = []
	if not world.has("weeded"):
		world["weeded"] = 0
	if not world.has("sticks"):
		world["sticks"] = 0
	if not world.has("swept"):
		world["swept"] = []
	if not world.has("edged"):
		world["edged"] = []
	if not world.has("first_day"):
		world["first_day"] = false
	if not world.has("layout"):
		world["layout"] = ""
	if not world.has("house"):
		world["house"] = {}
	if not world.has("parent_pin"):
		world["parent_pin"] = ""
	if not world.has("day_count"):
		world["day_count"] = 1
	if not world.has("avatar"):
		world["avatar"] = {"skin": 1, "hair_color": 0, "hair": "hair_short", "top": "top_red", "bottom": "bot_blue", "shoes": "shoe_brown", "hat": "hat_none"}
	if not world.has("owned"):
		world["owned"] = []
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
		"watered": [],
		"raked": [],
		"weeded": 0,
		"sticks": 0,
		"swept": [],
		"edged": [],
		"first_day": false,
		"layout": "",
		"house": {},
		"parent_pin": "",
		"day_count": 1,
		"avatar": {"skin": 1, "hair_color": 0, "hair": "hair_short", "top": "top_red", "bottom": "bot_blue", "shoes": "shoe_brown", "hat": "hat_none"},
		"owned": [],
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

## Put a list of chores back to waiting, and save once for the whole list.
## Used by a new day, when every daily chore comes back.
func reset_chores(ids: Array) -> void:
	for id in ids:
		var key := str(id)
		var found := false
		for c in world["chores"]:
			if str(c.get("id", "")) == key:
				c["state"] = "waiting"
				found = true
				break
		if not found:
			world["chores"].append({"id": key, "state": "waiting"})
	save_all()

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

## Shift every mopped cell key by (dx, dz). Used when the house grows and
## the old cells move to new indices, so the clean tiles stay clean.
func shift_mopped(dx: int, dz: int) -> void:
	var out: Array = []
	for key in world["mopped"]:
		var parts: PackedStringArray = str(key).split(",")
		if parts.size() >= 2:
			var nx := int(parts[0]) + dx
			var nz := int(parts[1]) + dz
			var nkey := "%d,%d" % [nx, nz]
			if not out.has(nkey):
				out.append(nkey)
		else:
			out.append(key)
	world["mopped"] = out
	save_all()

func set_mopped(cell: Vector2i) -> void:
	var key := "%d,%d" % [cell.x, cell.y]
	if world["mopped"].has(key):
		return
	world["mopped"].append(key)
	save_all()

# --- yard chore helpers -----------------------------------------------------

func is_watered(cell: Vector2i) -> bool:
	return world["watered"].has("%d,%d" % [cell.x, cell.y])

func set_watered(cell: Vector2i) -> void:
	var key := "%d,%d" % [cell.x, cell.y]
	if world["watered"].has(key):
		return
	world["watered"].append(key)
	save_all()

func is_raked(cell: Vector2i) -> bool:
	return world["raked"].has("%d,%d" % [cell.x, cell.y])

func set_raked(cell: Vector2i) -> void:
	var key := "%d,%d" % [cell.x, cell.y]
	if world["raked"].has(key):
		return
	world["raked"].append(key)
	save_all()

func weeded_count() -> int:
	return int(world.get("weeded", 0))

func set_weeded(n: int) -> void:
	world["weeded"] = n
	save_all()

func sticks_count() -> int:
	return int(world.get("sticks", 0))

func set_sticks(n: int) -> void:
	world["sticks"] = n
	save_all()

func is_swept(cell: Vector2i) -> bool:
	return world["swept"].has("%d,%d" % [cell.x, cell.y])

func set_swept(cell: Vector2i) -> void:
	var key := "%d,%d" % [cell.x, cell.y]
	if world["swept"].has(key):
		return
	world["swept"].append(key)
	save_all()

func is_edged(cell: Vector2i) -> bool:
	return world["edged"].has("%d,%d" % [cell.x, cell.y])

func set_edged(cell: Vector2i) -> void:
	var key := "%d,%d" % [cell.x, cell.y]
	if world["edged"].has(key):
		return
	world["edged"].append(key)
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

## The parent PIN (4 digits). Empty means none set yet.
func parent_pin() -> String:
	return str(world.get("parent_pin", ""))

func set_parent_pin(pin: String) -> void:
	world["parent_pin"] = pin
	save_all()

func day_count() -> int:
	return int(world.get("day_count", 1))

func set_day_count(n: int) -> void:
	world["day_count"] = n
	save_all()

# --- avatar and owned items -------------------------------------------------

func avatar() -> Dictionary:
	var a: Variant = world.get("avatar", {})
	if typeof(a) != TYPE_DICTIONARY:
		return {"skin": 1, "hair_color": 0, "hair": "hair_short", "top": "top_red", "bottom": "bot_blue", "shoes": "shoe_brown", "hat": "hat_none"}
	return (a as Dictionary).duplicate(true)

func set_avatar(a: Dictionary) -> void:
	world["avatar"] = a.duplicate(true)
	save_all()

func owned() -> Array:
	var o: Variant = world.get("owned", [])
	if typeof(o) != TYPE_ARRAY:
		return []
	return (o as Array).duplicate()

func own(id: String) -> void:
	var o: Array = world.get("owned", [])
	if not o.has(id):
		o.append(id)
	world["owned"] = o
	save_all()

const _AVATAR = preload("res://scripts/avatar.gd")

func is_owned(id: String) -> bool:
	if _AVATAR.is_free_id(id):
		return true
	return owned().has(id)

## Start again on a new home: a fresh world and the first-day 30 points.
func start_new_home(layout_id: String) -> void:
	world = _new_world()
	world["layout"] = layout_id
	wallet = {"next_id": 1, "log": []}
	save_all()
