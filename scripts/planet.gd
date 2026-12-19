extends AnimatableBody2D

class_name Planet

@export var planet_size := 1.0
@export var base_gravity := 980.0
@export var rotation_speed := 0.1

@export var points: PackedVector2Array
@export var planetRects: Array[Rect2] = [
	# tall rect
	Rect2(-20, -60, 40, 120),
	# wide rect
	Rect2(-60, 0, 120, 40)
]


func _ready() -> void:
	scale = Vector2.ONE * planet_size
	$Area2D.gravity = base_gravity * planet_size
	
	for rect in planetRects:
		var shape := RectangleShape2D.new()
		shape.size = rect.size
		var col := CollisionShape2D.new()
		col.shape = shape
		col.position = rect.get_center()
		add_child(col)
		
	if points.size() >= 3:
		var collision_poly = CollisionPolygon2D.new()
		collision_poly.polygon = points
		add_child(collision_poly)

func _draw() -> void:
	for rect in planetRects:
		draw_rect(rect, Color.LIGHT_GRAY)
	if points.size() >= 3:
		draw_colored_polygon(points, Color("#47d155"))

func _physics_process(delta: float) -> void:
	rotation += rotation_speed * delta
