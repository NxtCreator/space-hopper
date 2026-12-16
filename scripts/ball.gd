extends RigidBody2D

var hop := Vector2.ZERO
@export var hop_strength := 4
@export var max_drag := 200.0
var dragging := false
var drag_start := Vector2.ZERO

func _draw() -> void:
	draw_circle(Vector2.ZERO, 10, Color.ORANGE_RED)
	#linear_velocity = Vector2(100, 0)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		dragging = true
		drag_start = get_global_mouse_position()
		$AimIndicator.visible = true
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		dragging = false
		hop = drag_start - get_global_mouse_position()
		hop = hop.limit_length(max_drag)
		apply_central_impulse(hop * hop_strength)
		$AimIndicator.visible = false

func _process(_delta: float) -> void:
	if dragging:
		hop = drag_start - get_global_mouse_position()
		hop = hop.limit_length(max_drag)
		$AimIndicator.global_rotation =  hop.angle()
		$AimIndicator.power = hop.length() / max_drag
