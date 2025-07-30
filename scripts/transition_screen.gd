extends CanvasLayer

@onready var color_rect: ColorRect = $ColorRect
@onready var animation_player: AnimationPlayer = $AnimationPlayer

signal on_transition_finished

func _ready() -> void:
	color_rect.visible = false
		
func transition() -> void:
	color_rect.visible = true
	animation_player.play("fade_out")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "fade_out":
		on_transition_finished.emit()
		animation_player.play("fade_in")
	elif anim_name == "fade_in":
		color_rect.visible = false # Replace with function body.
