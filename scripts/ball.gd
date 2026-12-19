extends RigidBody2D

@export var hop_strength := 4.0
@export var max_drag := 200.0
signal  goal_reached(goal: Node2D)

var dragging := false
var drag_start := Vector2.ZERO

func get_hop() -> Vector2:
	return (drag_start - get_viewport().get_mouse_position()).limit_length(max_drag)

func lock() -> void:
	set_process_input(false)
	dragging = false
	$AimIndicator.visible = false

func _draw() -> void:
	draw_circle(Vector2.ZERO, 10, Color.ORANGE_RED)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		dragging = true
		drag_start = get_viewport().get_mouse_position()
		$AimIndicator.visible = true
	elif event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		dragging = false
		var hop = get_hop()
		apply_central_impulse(hop * hop_strength)
		$AimIndicator.visible = false

func _process(_delta: float) -> void:
	if dragging:
		var hop = get_hop()
		$AimIndicator.global_rotation =  hop.angle()
		$AimIndicator.power = hop.length() / max_drag


func _on_body_entered(body: Node) -> void:
	if body.is_in_group("goal"):
		goal_reached.emit(body)
