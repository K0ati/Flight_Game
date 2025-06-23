extends Area3D

const ROT_SPEED = 0.1
const COIN_GOAL = 8
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotate_y(ROT_SPEED)



func _on_body_entered(body: Node3D) -> void:
	$AnimationPlayer.play("bounce")
	Global.coins += 1
	print(Global.coins)
	
	if Global.coins >= COIN_GOAL:
		get_tree().change_scene_to_file("res://win.tscn")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free() # Replace with function body.
