extends Node

var coins := 0
var selected_plane: Plane_Class = null
var selected_map: Map_Class = null
var selected_map_index: int = 0
var plane_state: int = 0
var scene_path_to_load: String
var front_ray_length: float
var explosion_radius: float
var joystick_mode := false

func load_scene(scene: String) -> void:
	var loadingScreen := load("res://scenes/loading.tscn")
	Global.scene_path_to_load = scene
	get_tree().change_scene_to_packed(loadingScreen)
