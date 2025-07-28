extends Node

var points: int = 0
var selected_plane: Plane_Class = null
var selected_map: Map_Class = null
var plane_state: int = 0
var scene_path_to_load: String
var front_ray_length: float
var explosion_radius: float
var joystick_mode: bool = true
var fuel_boost: float = 0.0
var collectable_array: Array[Collectable_Class]

func load_scene(scene: String) -> void:
	var loadingScreen: Resource = load("res://scenes/loading.tscn")
	Global.scene_path_to_load = scene
	get_tree().change_scene_to_packed(loadingScreen)
