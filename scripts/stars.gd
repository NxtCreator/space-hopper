extends Node2D

var stars: Array[Vector2] = []

func _ready() -> void:
	var screen_size = get_viewport_rect().size
	for i in range(150):
		var star := Vector2(randf_range(0, screen_size.x), randf_range(0, screen_size.y))
		stars.append(star)

func _draw() -> void:
	for star in stars:
		draw_circle(star, 2, Color.WHITE)
