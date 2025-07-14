extends Area3D

const ROT_SPEED = 0.1
const COIN_GOAL = 1
func _ready() -> void:
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	rotate_y(ROT_SPEED)

func _on_body_entered(_body: CharacterBody3D) -> void:
	$AnimationPlayer.play("bounce")
	Global.coins += 1
	print(Global.coins)

func _on_animation_player_animation_finished(_anim_name: StringName) -> void:
	queue_free() # Replace with function body.
