extends Control
## A round gold coin, drawn in code so it looks the same at every size.
## Use it everywhere points are shown: the points badge, the shop prices and
## the greyed rows in the task list.

var radius := 12.0

func _init(r := 12.0) -> void:
	radius = r
	custom_minimum_size = Vector2(radius * 2.0, radius * 2.0)
	size = custom_minimum_size
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _draw() -> void:
	var c := Vector2(radius, radius)
	draw_circle(c, radius, Color(0.86, 0.66, 0.16))
	draw_circle(c, radius - 1.5, Color(0.98, 0.79, 0.26))
	draw_arc(c, radius - 3.5, 0.0, TAU, 28, Color(0.78, 0.58, 0.10), 1.5)
	draw_circle(c, radius * 0.42, Color(1.0, 0.92, 0.62))
