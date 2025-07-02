extends Node3D

@onready var plane_display_node: Node3D = $PlaneShell
@onready var selection_button = $MainUI/SelectionSelector
@onready var play_button = $MainUI/PlayButton
@onready var plane_label = $MainUI/PlaneSelectionRoot/PlaneLabel
@onready var display = $MainUI/MapSelectionRoot/DisplayContainer
@onready var left_button = $MainUI/MapSelectionRoot/LeftMapNav
@onready var right_button = $MainUI/MapSelectionRoot/RightMapNav
@onready var map_label = $MainUI/MapSelectionRoot/MapLabel

@export var plane_options: Array[Plane_Class]
@export var map_options: Array[Map_Class]
@onready var selected_plane: Plane_Class = plane_options[0]
@onready var selected_map: Map_Class = map_options[0]

var plane_selection_mode = true
var plane_index := 0
var map_index := 0
var current_plane: Node3D = null
var current_map: Node3D = null


func _ready() -> void:
	$MainUI/MapSelectionRoot.visible = false
	$MainUI/PlaneSelectionRoot.visible = true
	$HangarCamera.make_current()
	update_plane_display()
	update_map_display()

func update_plane_display():
	if current_plane:
		current_plane.queue_free()

	selected_plane = plane_options[plane_index]
	current_plane = selected_plane.mesh.instantiate()
	plane_display_node.add_child(current_plane)
	plane_display_node.rotation = Vector3(0, 0, 0)
	plane_label.text = selected_plane.plane_name

func update_map_display():
	if current_map:
		current_map.queue_free()

	selected_map = map_options[map_index]
	display.texture = selected_map.display_image
	map_label.text = selected_map.name

func _on_play_button_pressed() -> void:
	Global.selected_plane = selected_plane
	Global.selected_map = selected_map
	get_tree().change_scene_to_file("res://scenes/world.tscn")

func _on_right_arrow_pressed() -> void:
	plane_index = (plane_index + 1) % plane_options.size()
	update_plane_display()
func _on_left_arrow_pressed() -> void:
	plane_index = (plane_index - 1) % plane_options.size()
	update_plane_display()
func _on_left_map_nav_pressed() -> void:
	map_index = (map_index - 1) % map_options.size()
	update_map_display()
func _on_right_map_nav_pressed() -> void:
	map_index = (map_index + 1) % map_options.size()
	update_map_display()

func _on_selection_selector_pressed() -> void:
	if plane_selection_mode:
		selection_button.text = "Hangar"
	else:
		selection_button.text = "Map Selector"
	plane_selection_mode = !plane_selection_mode
	$MainUI/MapSelectionRoot.visible = !plane_selection_mode
	$MainUI/PlaneSelectionRoot.visible = plane_selection_mode
