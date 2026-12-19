extends CanvasLayer

signal continue_pressed

func _ready() -> void:
	visible = false
	%ContinueButton.pressed.connect(_on_continue)

func show_screen() -> void:
	visible = true

func _unhandled_input(event: InputEvent) -> void:
	if visible and event.is_action_pressed("ui_accept"):
		_on_continue()

func _on_continue() -> void:
	continue_pressed.emit()
