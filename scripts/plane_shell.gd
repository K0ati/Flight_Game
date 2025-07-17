extends Node3D

var rotating := false
var prev_mouse_position : Vector2
var next_mouse_position : Vector2

@onready var camera := $HangarCamera 
@export var offset : Vector3

func _process(delta: float) -> void:
	if (Input.is_action_just_pressed("Rotate")):
		rotating = true
		prev_mouse_position = get_viewport().get_mouse_position()

	if (Input.is_action_just_released("Rotate")):
		rotating = false

	if (rotating):
		next_mouse_position = get_viewport().get_mouse_position()
		rotate_y((next_mouse_position.x - prev_mouse_position.x) * .35 * delta)
		prev_mouse_position = next_mouse_position

	camera.global_position = lerp(camera.global_position, global_position + get_parent().selected_plane.zoom * offset * .3, .2)
	camera.look_at(global_position)
