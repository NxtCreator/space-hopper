extends StaticBody2D

var points := PackedVector2Array([
	Vector2(-20, -60),
	Vector2(20, -60),
	Vector2(20, -20),
	Vector2(60, -20),
	Vector2(60, 20),
	Vector2(20, 20),
	Vector2(20, 60),
	Vector2(-20, 60),
	Vector2(-20, 20),
	Vector2(-60, 20),
	Vector2(-60, -20),
	Vector2(-20, -20)
])

func _draw() -> void:
	draw_colored_polygon(points, Color.LIGHT_GRAY)
	$CollisionShape2D.polygon = points
