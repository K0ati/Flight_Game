extends Node3D

@export var radius: float
@onready var debris = $debris
@onready var smoke = $smoke
@onready var fire = $fire

func _ready() -> void:
	debris.draw_pass_1.top_radius = radius / 10
	debris.draw_pass_1.height = radius * 2
	
	smoke.draw_pass_1.radius = radius
	smoke.draw_pass_1.height = radius * 2
	
	fire.draw_pass_1.radius = radius
	fire.draw_pass_1.height = radius * 2
	
	var sc = radius * 1.5
	scale = Vector3(sc, sc, sc)
func explode():
	debris.emitting = true
	smoke.emitting = true
	fire.emitting = true
	await get_tree().create_timer(2.0).timeout
	#queue_free()
