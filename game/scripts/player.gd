extends CharacterBody3D
## The child. Blocky placeholder for the slice; the CC0 Quaternius character
## and its animations replace these meshes later without touching this script.

const SPEED := 7.0
const GRAVITY := 22.0
const TURN_SPEED := 8.0

var input_vector := Vector2.ZERO
var min_x := -21.0
var min_z := -27.3
var max_x := 21.0
var max_z := 21.0
var mowing := false
var mopping := false
var watering := false
var _mower: Node3D
var _mop: Node3D
var _can: Node3D
var _bucket: Node3D
var _shears: Node3D
var _basket: Node3D
## The tool in the child's hands: "", "mower", "mop", "can", "bucket",
## "shears" or "basket".
var tool := ""
var _arms: Array[Node3D] = []
var visual: Node3D
var _avatar: Dictionary = {}

func _ready() -> void:
	var shape := CollisionShape3D.new()
	var capsule := CapsuleShape3D.new()
	capsule.radius = 0.4
	capsule.height = 1.5
	shape.shape = capsule
	shape.position.y = 0.75
	add_child(shape)

	# The look comes from the saved avatar.
	_apply_avatar(Save.avatar())

	_mower = Node3D.new()
	_mower.position = Vector3(0, 0.3, 0.65)
	_prop_part(_mower, _box_mesh(Vector3(0.85, 0.3, 0.6)), Color(0.85, 0.2, 0.2), Vector3.ZERO)
	_prop_part(_mower, _box_mesh(Vector3(0.06, 0.6, 0.06)), Color(0.3, 0.3, 0.35), Vector3(0, 0.4, -0.2))
	_mower.visible = false
	add_child(_mower)

	_mop = Node3D.new()
	_mop.position = Vector3(0, 0.25, 0.65)
	_prop_part(_mop, _box_mesh(Vector3(0.08, 1.6, 0.08)), Color(0.72, 0.55, 0.35), Vector3(0, 0.6, 0))
	_prop_part(_mop, _box_mesh(Vector3(0.55, 0.12, 0.4)), Color(0.82, 0.85, 0.9), Vector3(0, -0.25, 0))
	_mop.visible = false
	add_child(_mop)

	# The watering can, held out in front so the child can see it.
	_can = Node3D.new()
	_can.position = Vector3(0.34, 0.52, 0.5)
	_can.rotation_degrees = Vector3(-35, 0, 0)
	_prop_part(_can, _box_mesh(Vector3(0.3, 0.3, 0.26)), Color(0.42, 0.62, 0.85), Vector3.ZERO)
	_prop_part(_can, _box_mesh(Vector3(0.07, 0.07, 0.3)), Color(0.7, 0.74, 0.8), Vector3(0, 0.02, 0.26))
	_prop_part(_can, _box_mesh(Vector3(0.05, 0.22, 0.05)), Color(0.7, 0.74, 0.8), Vector3(0, 0.2, -0.2))
	_can.visible = false
	add_child(_can)

	# A bucket of compost, for the plants and the veg.
	_bucket = Node3D.new()
	_bucket.position = Vector3(0.32, 0.42, 0.5)
	_prop_part(_bucket, _box_mesh(Vector3(0.34, 0.3, 0.3)), Color(0.35, 0.55, 0.35), Vector3.ZERO)
	_prop_part(_bucket, _box_mesh(Vector3(0.26, 0.06, 0.22)), Color(0.28, 0.2, 0.12), Vector3(0, 0.17, 0))
	_bucket.visible = false
	add_child(_bucket)

	# Garden shears, for the bushes.
	_shears = Node3D.new()
	_shears.position = Vector3(0.32, 0.55, 0.55)
	_shears.rotation_degrees = Vector3(-20, 0, 12)
	_prop_part(_shears, _box_mesh(Vector3(0.05, 0.5, 0.08)), Color(0.7, 0.72, 0.75), Vector3(0, 0.2, 0))
	_prop_part(_shears, _box_mesh(Vector3(0.05, 0.5, 0.08)), Color(0.7, 0.72, 0.75), Vector3(0, 0.2, 0.1))
	_prop_part(_shears, _box_mesh(Vector3(0.16, 0.2, 0.06)), Color(0.85, 0.3, 0.3), Vector3(0, -0.1, 0.05))
	_shears.visible = false
	add_child(_shears)

	# A basket, for the harvest.
	_basket = Node3D.new()
	_basket.position = Vector3(0.34, 0.42, 0.52)
	_prop_part(_basket, _box_mesh(Vector3(0.4, 0.06, 0.32)), Color(0.72, 0.55, 0.3), Vector3(0, -0.12, 0))
	_prop_part(_basket, _box_mesh(Vector3(0.4, 0.22, 0.05)), Color(0.66, 0.5, 0.26), Vector3(0, 0, 0.14))
	_prop_part(_basket, _box_mesh(Vector3(0.4, 0.22, 0.05)), Color(0.66, 0.5, 0.26), Vector3(0, 0, -0.14))
	_prop_part(_basket, _box_mesh(Vector3(0.05, 0.22, 0.32)), Color(0.66, 0.5, 0.26), Vector3(0.18, 0, 0))
	_prop_part(_basket, _box_mesh(Vector3(0.05, 0.22, 0.32)), Color(0.66, 0.5, 0.26), Vector3(-0.18, 0, 0))
	_basket.visible = false
	add_child(_basket)

func _box_mesh(size: Vector3) -> Mesh:
	var b := BoxMesh.new()
	b.size = size
	return b

func _mat(color: Color) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.albedo_color = color
	m.roughness = 0.9
	return m

func _add(mesh: Mesh, color: Color, pos: Vector3) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.position = pos
	mi.material_override = _mat(color)
	add_child(mi)
	return mi

func _box(size: Vector3, color: Color, pos: Vector3) -> MeshInstance3D:
	return _add(_box_mesh(size), color, pos)

func _sphere(radius: float, color: Color, pos: Vector3) -> MeshInstance3D:
	var s := SphereMesh.new()
	s.radius = radius
	s.height = radius * 2.0
	return _add(s, color, pos)

func _sphere_cap(radius: float, color: Color, pos: Vector3) -> MeshInstance3D:
	var s := SphereMesh.new()
	s.radius = radius
	s.height = radius * 0.9
	s.is_hemisphere = true
	return _add(s, color, pos)

func _prop_part(parent: Node3D, mesh: Mesh, color: Color, pos: Vector3) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.position = pos
	mi.material_override = _mat(color)
	parent.add_child(mi)
	return mi

func apply_avatar(a: Dictionary) -> void:
	_apply_avatar(a)

func _apply_avatar(a: Dictionary) -> void:
	_avatar = a.duplicate(true)
	if visual != null:
		visual.queue_free()
		visual = null
	var AvatarScript := preload("res://scripts/avatar.gd")
	visual = AvatarScript.build(a)
	add_child(visual)

## Put one tool in the child's hands, or none with "".
func set_tool(name: String) -> void:
	tool = name
	mowing = name == "mower"
	mopping = name == "mop"
	watering = name == "can"
	_mower.visible = mowing
	_mop.visible = mopping
	_can.visible = watering
	_bucket.visible = name == "bucket"
	_shears.visible = name == "shears"
	_basket.visible = name == "basket"
	_move_arms()

func set_mowing(on: bool) -> void:
	set_tool("mower" if on else "")

func set_mopping(on: bool) -> void:
	set_tool("mop" if on else "")

func set_watering(on: bool) -> void:
	set_tool("can" if on else "")

func _move_arms() -> void:
	for arm in _arms:
		arm.position.z = 0.22 if tool != "" else 0.0

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	else:
		velocity.y = 0.0

	var dir := Vector3(input_vector.x, 0.0, input_vector.y)
	if dir.length() > 1.0:
		dir = dir.normalized()
	velocity.x = dir.x * SPEED
	velocity.z = dir.z * SPEED
	move_and_slide()

	if dir.length() > 0.15:
		var want := atan2(dir.x, dir.z)
		rotation.y = lerp_angle(rotation.y, want, TURN_SPEED * delta)

	# Keep the child inside the plot of the chosen home.
	global_position.x = clampf(global_position.x, min_x, max_x)
	global_position.z = clampf(global_position.z, min_z, max_z)
