extends Node2D

var power := 0.0:
	set(value):
		power = value
		queue_redraw()

var chevron := PackedVector2Array([
	Vector2(19, -8),
	Vector2(29, 0),
	Vector2(19, 8),
])

func _ready() -> void:
	visible = false

func _draw() -> void:
	var count := clampi(ceili(power * 4.0), 1, 4)
	
	for i in range(count):
		draw_set_transform(Vector2(i * 14, 0))
		draw_polyline(chevron, Color.GREEN, 3.0)
	draw_set_transform(Vector2.ZERO)
