extends Area3D

@export var collectable: Collectable_Class
@onready var map_mesh: MeshInstance3D = %MapMesh
@onready var mesh_shell: MeshInstance3D = %MeshShell
@onready var collect_sfx: AudioStreamPlayer = %CollectSFX
@onready var collect_anim: AnimationPlayer = %CollectAnim
@onready var glow_mesh: MeshInstance3D = $GlowMesh

const ROT_SPEED = 0.02

func _ready() -> void:
	if collectable == null:
		print("Null Collectable")
		return

	var coll_mesh: Node3D = collectable.mesh.instantiate()
	mesh_shell.add_child(coll_mesh)

func _process(_delta: float) -> void:
	rotate_y(ROT_SPEED)
	glow_mesh.rotate_y(-ROT_SPEED * 3)

func _on_body_entered(_body: CharacterBody3D) -> void:
	if collect_anim.is_playing(): # Prevent multiple collects
		print("Repeat Entry")
		return
	
	Global.fuel_boost += collectable.fuel_boost
	Global.points += collectable.point_value
	if collectable not in Global.collectable_array:
		Global.collectable_array.append(collectable)
		print("New Collectable Type Added")
	else:
		print("Collectable Type Already Collected")
	collect_sfx.play()
	if map_mesh:
		map_mesh.queue_free()
	collect_anim.play("collect")

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	await collect_sfx.finished # Sound
	queue_free()
