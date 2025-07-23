extends Area3D

const ROT_SPEED = 0.1
@export var collectable: PackedScene
@export var point_value: int
@export var fuel_value: float = 5
@export var plane: CharacterBody3D

@onready var animation_player: AnimationPlayer = $MeshShell/AnimationPlayer
@onready var mesh_shell: Node3D = $MeshShell
@onready var collect_sfx: AudioStreamPlayer = $CollectSFX

func _ready() -> void:
	var collectable_mesh: Node3D = collectable.instantiate()
	mesh_shell.add_child(collectable_mesh)

func _process(_delta: float) -> void:
	rotate_y(ROT_SPEED)

func _on_body_entered(_body: CharacterBody3D) -> void:
	collect_sfx.play()
	animation_player.play("collect")
	Global.fuel_boost += fuel_value
	Global.coins += point_value

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	await collect_sfx.finished
	queue_free()
