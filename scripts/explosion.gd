extends Node3D

@onready var debris = $debris
@onready var smoke = $smoke
@onready var fire = $fire

func explode():
	debris.emitting = true
	smoke.emitting = true
	fire.emitting = true
	await get_tree().create_timer(2.0).timeout
	#queue_free()
