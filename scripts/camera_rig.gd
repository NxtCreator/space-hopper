extends Camera2D

@export var target: Node2D
@export var win := false

var pos: Vector2
var goal: Vector2
var vel: Vector2
var cam_range := 100.0
var range_rising := false

func _update_range():
	if win:
		if cam_range > 25.0:
			cam_range -= 0.1
		return
		
	if range_rising  and cam_range < 100.0:
		cam_range += 0.2
	if not range_rising and cam_range > 50.0:
		cam_range -= 0.1
	if cam_range > 50.0 and cam_range < 51.0:
		range_rising = true
	if cam_range > 99.0 and cam_range < 100.0:
		range_rising = false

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
	_update_range()
	zoom = Vector2.ONE * (100.0 / cam_range)
	
	
