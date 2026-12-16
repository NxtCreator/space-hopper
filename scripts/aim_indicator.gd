extends Node2D

var power := 0.0

var chevron := PackedVector2Array([
	Vector2(19, -8),
	Vector2(29, 0),
	Vector2(19, 8),
])

func _ready() -> void:
	visible = false

func _draw() -> void:
	draw_polyline(chevron, Color.GREEN, 3.0)
