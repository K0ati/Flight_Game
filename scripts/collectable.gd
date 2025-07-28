extends Area3D

@export var collectable: Collectable_Class

@onready var animation_player: AnimationPlayer = $MeshShell/AnimationPlayer
@onready var mesh_shell: Node3D = $MeshShell
@onready var coll_sfx: AudioStreamPlayer = $CollectSFX

const ROT_SPEED = 0.05

func _ready() -> void:
	if collectable == null:
		print("Null Collectable")
		return

	var coll_mesh: Node3D = collectable.mesh.instantiate()
	mesh_shell.add_child(coll_mesh)

func _process(_delta: float) -> void:
	rotate_y(ROT_SPEED)

func _on_body_entered(_body: CharacterBody3D) -> void:
	if animation_player.is_playing(): # Prevent multiple collects
		print("Repeat Entry")
		return
	print("Successful Collection")
	
	Global.fuel_boost += collectable.fuel_boost
	Global.points += collectable.point_value

	if collectable not in Global.collectable_array:
		Global.collectable_array.append(collectable)
		print("New Collectable Type Added")
	else:
		print("Collectable Type Already Collected")
	coll_sfx.play()
	animation_player.play("collect")

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	await coll_sfx.finished # Sound
	queue_free()
