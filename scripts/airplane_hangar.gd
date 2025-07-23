extends Node3D

@export var plane_options: Array[Plane_Class]
@export var map_options: Array[Map_Class]

@onready var plane_right: Button = $MainUI/PlaneRight
@onready var plane_left: Button = $MainUI/PlaneLeft
@onready var map_select: Control = $MainUI/MapSelect
@onready var plane_display_node: Node3D = $PlaneShell
@onready var toggle_select: Button = $MainUI/ToggleSelect
@onready var plane_label: Label = $MainUI/PlaneLabel
@onready var map_label: Label = $MainUI/MapSelect/MapLabel
@onready var display: TextureRect = $MainUI/MapSelect/MapDisplay

@onready var hangar_camera: Camera3D = $PlaneShell/HangarCamera

@onready var selected_plane: Plane_Class = plane_options[0]
@onready var selected_map: Map_Class = map_options[0]

var plane_index: int = 0
var map_index: int = 0
var selecting_plane: bool = true
var current_plane: Node3D = null
var current_map: Node3D = null

func _ready() -> void:
	hangar_camera.make_current()
	update_plane_display()
	update_map_display()

func update_plane_display() -> void:
	if current_plane:
		current_plane.queue_free()

	selected_plane = plane_options[plane_index]
	current_plane = selected_plane.mesh.instantiate()
	plane_display_node.add_child(current_plane)
	plane_display_node.rotation = Vector3(0, deg_to_rad(160), 0) # Default orientation
	plane_label.text = selected_plane.plane_name

func update_map_display() -> void:
	if current_map:
		current_map.queue_free()
	selected_map = map_options[map_index]
	display.texture = selected_map.display_image
	map_label.text = selected_map.name

func _on_plane_left_pressed() -> void:
	plane_index = (plane_index - 1) % plane_options.size()
	update_plane_display()

func _on_plane_right_pressed() -> void:
	plane_index = (plane_index + 1) % plane_options.size()
	update_plane_display()

func _on_map_left_pressed() -> void:
	map_index = (map_index - 1) % map_options.size()
	update_map_display()

func _on_map_right_pressed() -> void:
	map_index = (map_index + 1) % map_options.size()
	update_map_display()

func _on_toggle_select_pressed() -> void:
	toggle_select.text = "Hangar" if selecting_plane else "Map Selector"
	selecting_plane = not selecting_plane
	plane_right.visible = selecting_plane # Show arrows if selecting plane
	plane_left.visible = selecting_plane
	map_select.visible = not selecting_plane

func _on_play_button_pressed() -> void:
	Global.selected_plane = selected_plane
	Global.selected_map = selected_map
	Global.front_ray_length = selected_plane.ray_length
	Global.explosion_radius = selected_plane.explosion_radius
	Global.load_scene("res://scenes/world.tscn")

func _on_reset_button_pressed() -> void:
	Global.load_scene("res://scenes/start_menu.tscn")
