extends Node3D

@export var plane_options: Array[Plane_Class]  # Array of Plane resources
@onready var plane_display_node: Node3D = $Plane_Display
var plane_index := 0
var current_plane: Node3D = null

#func _ready() -> void:
	#plane_display_node.add_child(plane_options[plane_index].mesh.instantiate())

func update_plane_display():
	if current_plane: #delete the previous plane on update
		current_plane.queue_free()

	var selected_plane: Plane_Class = plane_options[plane_index]
	current_plane = selected_plane.mesh.instantiate()
	plane_display_node.add_child(current_plane)
	
	$MainUI/PlaneLabel.text = selected_plane.plane_name

func _on_play_button_pressed() -> void:
	Global.selected_plane = plane_options[plane_index]
	get_tree().change_scene_to_file("res://scenes/world.tscn")

func _on_right_arrow_pressed() -> void:
	plane_index = (plane_index + 1) % plane_options.size()
	update_plane_display()

func _on_left_arrow_pressed() -> void:
	plane_index = (plane_index - 1) % plane_options.size()
	update_plane_display()
