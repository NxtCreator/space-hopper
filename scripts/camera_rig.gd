extends Camera2D

@export var target: Node2D

var pos: Vector2
var goal: Vector2
var vel: Vector2

func _ready() -> void:
	pos = target.global_position
	goal = target.global_position
	vel = Vector2.ZERO
	
	global_position = pos
	
func _physics_process(_delta: float) -> void:
	goal = target.global_position
	var pred := pos + vel * 20
	var acc := (goal - pred) * 0.01
	vel += acc
	pos += vel
	global_position = pos
	
