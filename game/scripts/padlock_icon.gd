extends Control
## A small grey padlock, drawn in code so it looks the same at every size.
## It marks the jobs that wait for a thing the child must buy first, so the
## row reads as a picture and not as words.

var radius := 22.0

func _init(r := 22.0) -> void:
	radius = r
	custom_minimum_size = Vector2(radius, radius)
	size = custom_minimum_size
	mouse_filter = Control.MOUSE_FILTER_IGNORE

func _draw() -> void:
	var w := radius
	var grey := Color(0.55, 0.52, 0.47)
	# The shackle: an open arc above the body.
	draw_arc(Vector2(w * 0.5, w * 0.46), w * 0.24, PI, TAU, 18, grey, w * 0.13)
	# The body.
	var body := Rect2(w * 0.16, w * 0.44, w * 0.68, w * 0.48)
	draw_rect(body, grey, true)
	# The keyhole, in the cream card colour, so it reads at small sizes.
	draw_circle(Vector2(w * 0.5, w * 0.62), w * 0.09, Color(0.98, 0.95, 0.86, 0.95))
	draw_rect(Rect2(w * 0.46, w * 0.64, w * 0.08, w * 0.16), Color(0.98, 0.95, 0.86, 0.95), true)
