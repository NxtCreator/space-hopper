extends Node2D

@export var max_distance := 3000.0
@export_file("*.tscn") var next_level := ""

@onready var ball := $Ball
@onready var camera := $Camera2D
@onready var level_complete := $LevelComplete

var start := Vector2.ZERO
var won := false

func _ready() -> void:
	start = ball.global_position
	ball.goal_reached.connect(_on_goal_reached)
	level_complete.continue_pressed.connect(_on_continue)

func _physics_process(_delta: float) -> void:
	if won:
		return
	if ball.global_position.distance_to(start) > max_distance:
		get_tree().reload_current_scene()

func _on_goal_reached(goal: Node2D) -> void:
	if won:
		return
	won = true
	ball.lock()
	camera.win = true
	goal.celebrate()
	await get_tree().create_timer(3.0).timeout
	level_complete.show_screen()

func _on_continue() -> void:
	if next_level == "":
		get_tree().reload_current_scene()
	else:
		get_tree().change_scene_to_file(next_level)
