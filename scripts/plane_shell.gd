extends Node3D

@export var offset : Vector3
@export var hangar_scene: Node3D
@onready var camera := $HangarCamera 

var rotating := false
var prev_mouse_position : Vector2
var next_mouse_position : Vector2

const ZOOM_LERP = 0.03
const OFFSET_SCALE = 0.3

func _ready() -> void:
	camera.global_position = global_position + offset

func _process(delta: float) -> void:
	if (Input.is_action_just_pressed("Rotate")):
		rotating = true
		prev_mouse_position = get_viewport().get_mouse_position()

	if (Input.is_action_just_released("Rotate")):
		rotating = false

	if (rotating):
		next_mouse_position = get_viewport().get_mouse_position()
		rotate_y((next_mouse_position.x - prev_mouse_position.x) * delta)
		prev_mouse_position = next_mouse_position

	var target_position: Vector3 = global_position + hangar_scene.selected_plane.zoom * offset * OFFSET_SCALE
	camera.global_position = lerp(camera.global_position, target_position, ZOOM_LERP)
	camera.look_at(global_position)
