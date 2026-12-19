extends  Planet

@export var ring_gap := 1.0
var celebrating := false

func celebrate() -> void:
	if celebrating:
		return
	celebrating = true
	for i in range(3):
		$CPUParticles2D.restart()
		await get_tree().create_timer(ring_gap).timeout
	celebrating = false
