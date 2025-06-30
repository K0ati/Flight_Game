extends Node3D

@export var plane_options: Array[Plane_Class]
@onready var plane_display_node: Node3D = $PlaneShell
var plane_index := 0
var current_plane: Node3D = null

func _ready() -> void:
	$MainUI/MapSelectionRoot.visible = false
	$HangarCamera.make_current()
	update_plane_display()

func update_plane_display():
	if current_plane:
		current_plane.queue_free()

	var selected_plane: Plane_Class = plane_options[plane_index]
	current_plane = selected_plane.mesh.instantiate()
	current_plane.rotation = Vector3(0, 0, 0) # Reset rotation of the new plane
	plane_display_node.add_child(current_plane)

	plane_display_node.rotation = Vector3(0, 0, 0)

	$MainUI/PlaneSelectionRoot/PlaneLabel.text = selected_plane.plane_name


func _on_play_button_pressed() -> void:
	Global.selected_plane = plane_options[plane_index]
	if $MainUI/PlayButton.text == "Choose Map":
		$MainUI/MapSelectionRoot.visible = true
		$MainUI/PlayButton.text = "Play"
		$MainUI/PlaneSelectionRoot.visible = false
	else:
		match $MainUI/MapSelectionRoot/MapLabel.text:
			"Modern City": get_tree().change_scene_to_file("res://scenes/default_city.tscn")
			"Cartoon City": get_tree().change_scene_to_file("res://scenes/low_poly_city.tscn")

func _on_right_arrow_pressed() -> void:
	plane_index = (plane_index + 1) % plane_options.size()
	update_plane_display()

func _on_left_arrow_pressed() -> void:
	plane_index = (plane_index - 1) % plane_options.size()
	update_plane_display()
