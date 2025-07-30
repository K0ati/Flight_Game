extends Node3D

@export var plane_options: Array[Plane_Class]
@export var map_options: Array[Map_Class]

@onready var plane_left: Button = %PlaneLeft
@onready var plane_right: Button = %PlaneRight
@onready var toggle_select: Button = %ToggleSelect
@onready var plane_label: Label = %PlaneLabel
@onready var map_label: Label = %MapLabel
@onready var display: TextureRect = %MapDisplay
@onready var map_select: Control = %MapUI
@onready var plane_info: HBoxContainer = %PlaneDetails

@onready var plane_shell: Node3D = $PlaneShell
@onready var hangar_camera: Camera3D = $PlaneShell/HangarCamera
@onready var plane_anim: AnimationPlayer = $MainUI/PlaneUI/PlaneUIAnim
@onready var map_anim: AnimationPlayer = $MainUI/MapUI/MapUIAnim

@onready var selected_plane: Plane_Class = plane_options[0]
@onready var selected_map: Map_Class = map_options[0]

var plane_index: int = 0
var map_index: int = 0
var selecting_plane: bool = true
var current_plane: Node3D = null
var current_map: Node3D = null

const DEFAULT_PLANE_ANGLE: float = 160

func _ready() -> void:
	update_plane_display()
	update_map_display()

func update_plane_display() -> void:
	if current_plane:
		current_plane.queue_free()
	
	selected_plane = plane_options[plane_index]
	current_plane = selected_plane.mesh.instantiate()
	plane_shell.add_child(current_plane)
	plane_shell.rotation = Vector3(0, deg_to_rad(DEFAULT_PLANE_ANGLE), 0)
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
	selecting_plane = not selecting_plane
	toggle_select.text = "Map Selector" if selecting_plane else "Hangar" 
	map_select.z_index = 0 if selecting_plane else 2
	var anim_name: String = "to_plane" if selecting_plane else "to_map"
	map_anim.play(anim_name)
	plane_anim.play(anim_name)
	for i: Object in [plane_right, plane_left, plane_info]: i.visible = selecting_plane	

func _on_play_button_pressed() -> void:
	Global.selected_plane = selected_plane
	Global.selected_map = selected_map
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	Global.load_scene("res://scenes/world.tscn")

func _on_reset_button_pressed() -> void:
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	Global.load_scene("res://scenes/start_menu.tscn")
