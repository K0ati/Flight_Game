extends Node3D

@export var rad: float = 1.0
@onready var debris := $debris
@onready var smoke := $smoke
@onready var fire := $fire
@onready var explode_sfx: AudioStreamPlayer = $ExplodeSFX

func update_explosion() -> void:
	debris.draw_pass_1.top_radius = rad / 10
	debris.draw_pass_1.height = rad * 2
	
	smoke.draw_pass_1.radius = rad
	smoke.draw_pass_1.height = rad * 2
	
	fire.draw_pass_1.radius = rad
	fire.draw_pass_1.height = rad * 2
	
	var sc := rad * 1.5
	scale = Vector3(sc, sc, sc)

func explode() -> void:
	explode_sfx.play()
	debris.emitting = true
	smoke.emitting = true
	fire.emitting = true
	await get_tree().create_timer(2.0).timeout
