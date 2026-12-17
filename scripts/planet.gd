extends StaticBody2D

@export var planet_size := 1.0
@export var base_gravity := 980.0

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

var planetRects := [
	Rect2(-20, -60, 40, 120),
	Rect2(-60, -20, 120, 40)
]


func _ready() -> void:
	scale = Vector2.ONE * planet_size
	#$CollisionShape2D.polygon = points
	$Area2D.gravity = base_gravity * planet_size
	
	for rect in planetRects:
		var shape := RectangleShape2D.new()
		shape.size = rect.size
		var col := CollisionShape2D.new()
		col.shape = shape
		add_child(col)

func _draw() -> void:
	#draw_colored_polygon(points, Color.LIGHT_GRAY)
	for rect in planetRects:
		draw_rect(rect, Color.LIGHT_GRAY)
