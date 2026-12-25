extends RefCounted
## Builds the child's 3D visual from an avatar dictionary, and holds the
## catalogue of clothes, hair, shoes and accessories the child can pick.
## Free starter items cost 0; the rest cost points.

const SKIN_TONES := [
	Color(0.95, 0.78, 0.62),
	Color(0.87, 0.68, 0.5),
	Color(0.72, 0.52, 0.36),
	Color(0.46, 0.3, 0.2),
]

const HAIR_COLORS := [
	Color(0.25, 0.17, 0.1),
	Color(0.62, 0.42, 0.22),
	Color(0.92, 0.78, 0.32),
	Color(0.95, 0.32, 0.32),
	Color(0.22, 0.42, 0.85),
]

const HAIR_STYLES := [
	{"id": "hair_short", "label": "Short", "cost": 0, "free": true, "shape": "short"},
	{"id": "hair_medium", "label": "Medium", "cost": 0, "free": true, "shape": "medium"},
	{"id": "hair_long", "label": "Long", "cost": 0, "free": true, "shape": "long"},
	{"id": "hair_curly", "label": "Curly", "cost": 30, "free": false, "shape": "curly"},
	{"id": "hair_pony", "label": "Pony", "cost": 30, "free": false, "shape": "pony"},
]

const TOPS := [
	{"id": "top_red", "label": "Red", "cost": 0, "free": true, "color": Color(0.91, 0.35, 0.35)},
	{"id": "top_blue", "label": "Blue", "cost": 0, "free": true, "color": Color(0.3, 0.45, 0.85)},
	{"id": "top_green", "label": "Green", "cost": 0, "free": true, "color": Color(0.3, 0.7, 0.4)},
	{"id": "top_yellow", "label": "Yellow", "cost": 30, "free": false, "color": Color(0.95, 0.8, 0.3)},
	{"id": "top_purple", "label": "Purple", "cost": 30, "free": false, "color": Color(0.6, 0.35, 0.75)},
]

const BOTTOMS := [
	{"id": "bot_blue", "label": "Blue", "cost": 0, "free": true, "color": Color(0.24, 0.3, 0.55)},
	{"id": "bot_grey", "label": "Grey", "cost": 0, "free": true, "color": Color(0.5, 0.5, 0.55)},
	{"id": "bot_brown", "label": "Brown", "cost": 0, "free": true, "color": Color(0.55, 0.4, 0.25)},
	{"id": "bot_black", "label": "Black", "cost": 30, "free": false, "color": Color(0.18, 0.18, 0.2)},
	{"id": "bot_green", "label": "Green", "cost": 30, "free": false, "color": Color(0.25, 0.55, 0.35)},
]

const SHOES := [
	{"id": "shoe_brown", "label": "Brown", "cost": 0, "free": true, "color": Color(0.45, 0.3, 0.2)},
	{"id": "shoe_black", "label": "Black", "cost": 0, "free": true, "color": Color(0.15, 0.15, 0.18)},
	{"id": "shoe_red", "label": "Red", "cost": 20, "free": false, "color": Color(0.85, 0.25, 0.25)},
	{"id": "shoe_blue", "label": "Blue", "cost": 20, "free": false, "color": Color(0.25, 0.4, 0.8)},
]

const HATS := [
	{"id": "hat_none", "label": "None", "cost": 0, "free": true, "color": Color(0.8, 0.8, 0.8)},
	{"id": "hat_cap", "label": "Cap", "cost": 20, "free": false, "color": Color(0.9, 0.3, 0.3)},
	{"id": "hat_beanie", "label": "Beanie", "cost": 20, "free": false, "color": Color(0.3, 0.5, 0.8)},
]

static func default_avatar() -> Dictionary:
	return {
		"skin": 1,
		"hair_color": 0,
		"hair": "hair_short",
		"top": "top_red",
		"bottom": "bot_blue",
		"shoes": "shoe_brown",
		"hat": "hat_none",
	}

static func item_for(category: String, id: String) -> Dictionary:
	var list: Array = _list_for(category)
	for it in list:
		if str(it.get("id", "")) == id:
			return it
	return {}

static func _list_for(category: String) -> Array:
	match category:
		"hair": return HAIR_STYLES
		"top": return TOPS
		"bottom": return BOTTOMS
		"shoes": return SHOES
		"hat": return HATS
	return []

static func is_free(category: String, id: String) -> bool:
	var it := item_for(category, id)
	return bool(it.get("free", false))

static func category_of(id: String) -> String:
	for cat in ["hair", "top", "bottom", "shoes", "hat"]:
		if not item_for(cat, id).is_empty():
			return cat
	return ""

static func is_free_id(id: String) -> bool:
	var cat := category_of(id)
	if cat == "":
		return true
	return is_free(cat, id)

static func cost_of(category: String, id: String) -> int:
	var it := item_for(category, id)
	return int(it.get("cost", 0))

static func color_for(category: String, id: String) -> Color:
	var it := item_for(category, id)
	if it.has("color"):
		return it["color"]
	return Color.WHITE

static func build(avatar: Dictionary) -> Node3D:
	var root := Node3D.new()
	var skin_idx := int(avatar.get("skin", 1))
	var skin: Color = SKIN_TONES[clampi(skin_idx, 0, SKIN_TONES.size() - 1)]
	var hair_idx := int(avatar.get("hair_color", 0))
	var hair_col: Color = HAIR_COLORS[clampi(hair_idx, 0, HAIR_COLORS.size() - 1)]
	var top_id := str(avatar.get("top", "top_red"))
	var bot_id := str(avatar.get("bottom", "bot_blue"))
	var shoe_id := str(avatar.get("shoes", "shoe_brown"))
	var hat_id := str(avatar.get("hat", "hat_none"))
	var hair_id := str(avatar.get("hair", "hair_short"))
	var top_col := color_for("top", top_id)
	var bot_col := color_for("bottom", bot_id)
	var shoe_col := color_for("shoes", shoe_id)

	# Body (shirt).
	_box(root, Vector3(0.8, 0.9, 0.5), top_col, Vector3(0, 0.95, 0))
	# Head.
	_sphere(root, 0.38, skin, Vector3(0, 1.68, 0))
	# Hair.
	_build_hair(root, hair_id, hair_col)
	# Arms.
	_box(root, Vector3(0.16, 0.55, 0.16), skin, Vector3(-0.48, 1.0, 0))
	_box(root, Vector3(0.16, 0.55, 0.16), skin, Vector3(0.48, 1.0, 0))
	# Legs.
	_box(root, Vector3(0.24, 0.55, 0.24), bot_col, Vector3(-0.19, 0.3, 0))
	_box(root, Vector3(0.24, 0.55, 0.24), bot_col, Vector3(0.19, 0.3, 0))
	# Shoes (feet).
	_box(root, Vector3(0.28, 0.12, 0.3), shoe_col, Vector3(-0.19, 0.06, 0.05))
	_box(root, Vector3(0.28, 0.12, 0.3), shoe_col, Vector3(0.19, 0.06, 0.05))
	# Hat.
	_build_hat(root, hat_id, color_for("hat", hat_id))
	return root

static func _build_hair(root: Node3D, id: String, col: Color) -> void:
	var item := item_for("hair", id)
	var shape := str(item.get("shape", "short"))
	match shape:
		"short":
			_sphere_cap(root, 0.4, col, Vector3(0, 1.75, 0))
		"medium":
			_sphere_cap(root, 0.42, col, Vector3(0, 1.72, 0))
			_box(root, Vector3(0.12, 0.25, 0.12), col, Vector3(0, 1.5, -0.32))
		"long":
			_sphere_cap(root, 0.42, col, Vector3(0, 1.72, 0))
			_box(root, Vector3(0.7, 0.55, 0.18), col, Vector3(0, 1.45, -0.28))
		"curly":
			_sphere(root, 0.42, col, Vector3(0, 1.72, 0))
		"pony":
			_sphere_cap(root, 0.4, col, Vector3(0, 1.75, 0))
			_box(root, Vector3(0.12, 0.4, 0.12), col, Vector3(0, 1.5, -0.42))
		_:
			_sphere_cap(root, 0.4, col, Vector3(0, 1.75, 0))

static func _build_hat(root: Node3D, id: String, col: Color) -> void:
	if id == "hat_none":
		return
	match id:
		"hat_cap":
			_box(root, Vector3(0.72, 0.18, 0.72), col, Vector3(0, 1.95, 0))
			_box(root, Vector3(0.85, 0.08, 0.35), col, Vector3(0, 1.9, 0.35))
		"hat_beanie":
			_sphere_cap(root, 0.42, col, Vector3(0, 1.85, 0))
			_box(root, Vector3(0.84, 0.12, 0.84), col, Vector3(0, 1.78, 0))

static func _mat(color: Color) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	m.roughness = 0.9
	return m

static func _add_mesh(root: Node3D, mesh: Mesh, color: Color, pos: Vector3) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.position = pos
	mi.material_override = _mat(color)
	root.add_child(mi)
	return mi

static func _box(root: Node3D, size: Vector3, color: Color, pos: Vector3) -> MeshInstance3D:
	var b := BoxMesh.new()
	b.size = size
	return _add_mesh(root, b, color, pos)

static func _sphere(root: Node3D, radius: float, color: Color, pos: Vector3) -> MeshInstance3D:
	var s := SphereMesh.new()
	s.radius = radius
	s.height = radius * 2.0
	return _add_mesh(root, s, color, pos)

static func _sphere_cap(root: Node3D, radius: float, color: Color, pos: Vector3) -> MeshInstance3D:
	var s := SphereMesh.new()
	s.radius = radius
	s.height = radius * 0.9
	s.is_hemisphere = true
	return _add_mesh(root, s, color, pos)
