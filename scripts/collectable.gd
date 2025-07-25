extends Area3D

@export var coll_array: Array[PackedScene]
@export var coll_index: int = 0
@export var point_value: int = 5
@export var fuel_boost: float = 5
@export var plane: CharacterBody3D

@onready var animation_player: AnimationPlayer = $MeshShell/AnimationPlayer
@onready var mesh_shell: Node3D = $MeshShell
@onready var coll_sfx: AudioStreamPlayer = $CollectSFX

const ROT_SPEED = 0.1

func _ready() -> void:
	if coll_array == null:
		return
	var coll_mesh: Node3D = coll_array[coll_index].instantiate()
	mesh_shell.add_child(coll_mesh)

func _process(_delta: float) -> void:
	rotate_y(ROT_SPEED)

func _on_body_entered(_body: CharacterBody3D) -> void:
	if animation_player.is_playing(): # Prevent multiple collects
		print("Double Entry")
		return

	Global.fuel_boost += fuel_boost
	Global.points += point_value

	coll_sfx.play()
	animation_player.play("collect")

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	await coll_sfx.finished
	queue_free()
