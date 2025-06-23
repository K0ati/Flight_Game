extends Node

@export var plane_options: Array[Resource]  # Array of Plane resources
@onready var plane_display_node: Node3D = $Planes  # Replace with your actual display node
@onready var label: Label = $Label  # UI text for name/description
@onready var button: Button = $SelectButton

var current_index := 0
var current_plane_instance: Node3D = null

func _ready():
	update_plane_display()

func _on_SelectButton_pressed():
	current_index = (current_index + 1) % plane_options.size()
	update_plane_display()

func update_plane_display():
	if current_plane_instance:
		current_plane_instance.queue_free()

	var selected_plane: Plane = plane_options[current_index]
	var new_plane_scene = selected_plane.mesh.instantiate()
	current_plane_instance = new_plane_scene
	plane_display_node.add_child(current_plane_instance)

	label.text = "%s\nSpeed: %.2f\n%s" % [
		selected_plane.plane_name,
		selected_plane.speed,
		selected_plane.description
	]

	# Optional: Set any speed-based game parameters here
	# e.g., player_plane.speed = selected_plane.speed
