extends Node2D

@export var stage_height1: float = 40.0 * scale.x
@export var stage_height2: float = 20.0 * scale.x

@export var max_height: float = 70.0
@onready var parent := $".."
@onready var lever: Node2D = $Lever

var target_y: float = 0
var pressing: bool = false
var deadzone: int = 15
var stage: int = 0

func _process(_delta: float) -> void:
	if pressing:
		if get_global_mouse_position().y < global_position.y - stage_height1:
			stage = 2 # Full Accel
		elif get_global_mouse_position().y < global_position.y - stage_height2:
			stage = 1 # Half accel
		elif get_global_mouse_position().y < global_position.y + stage_height2:
			stage = 0 # No accel
		elif get_global_mouse_position().y < global_position.y + stage_height1:
			stage = -1 # Half Decel
		else:
			stage = -2 # Full Decel
		target_y = clamp(get_global_mouse_position().y - position.y, -(max_height + 10), max_height + 10)
	else:
		target_y = stage * -max_height / 2
	lever.position.y = lerp(lever.position.y, target_y, 0.5)


func _on_button_button_down() -> void:
	pressing = true

func _on_button_button_up() -> void:
	pressing = false
