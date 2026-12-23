extends Control
## A fat thumb stick, bottom left. No text, no arrows. The child drags anywhere
## in the square. Touch is emulated as mouse here, so mouse events are enough.

var value := Vector2.ZERO

const RADIUS := 90.0
var _centre := Vector2.ZERO
var _knob := Vector2.ZERO
var _held := false

func _ready() -> void:
	custom_minimum_size = Vector2(240, 240)
	mouse_filter = Control.MOUSE_FILTER_STOP
	_centre = size * 0.5
	_knob = _centre
	resized.connect(func() -> void: _centre = size * 0.5)

func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		var mb := event as InputEventMouseButton
		if mb.button_index == MOUSE_BUTTON_LEFT:
			_held = mb.pressed
			if not _held:
				value = Vector2.ZERO
				_knob = _centre
				queue_redraw()
			else:
				_update(mb.position)
			accept_event()
	elif event is InputEventMouseMotion and _held:
		_update((event as InputEventMouseMotion).position)
		accept_event()

func _update(local: Vector2) -> void:
	var offset := local - _centre
	if offset.length() > RADIUS:
		offset = offset.normalized() * RADIUS
	_knob = _centre + offset
	value = offset / RADIUS
	queue_redraw()

func _draw() -> void:
	draw_circle(_centre, RADIUS + 14.0, Color(1, 1, 1, 0.28))
	draw_circle(_centre, RADIUS, Color(1, 1, 1, 0.35))
	draw_circle(_knob, 46.0, Color(1, 1, 1, 0.85))
