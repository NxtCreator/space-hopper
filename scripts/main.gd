extends Node2D

@export var max_distance := 3000.0
@onready var ball := $Ball
var start := Vector2.ZERO


func _ready() -> void:
	start = ball.global_position

func _physics_process(delta: float) -> void:
	if ball.global_position.distance_to(start) > max_distance:
		get_tree().reload_current_scene()
