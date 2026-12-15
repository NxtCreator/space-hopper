extends Node2D

var stars: Array[Vector2] = []

func _ready() -> void:
	for i in range(1000):
		var star := Vector2(randf_range(-2000, 2000), randf_range(-2000, 2000))
		stars.append(star)

func _draw() -> void:
	for i in stars:
		draw_circle(i, 2, Color.WHITE)
