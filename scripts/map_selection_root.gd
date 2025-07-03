extends Control

var current_index: int = 0

@export var options: Array[Map_Class] # or PackedScenes, strings, etc.
@onready var display = $DisplayContainer
@onready var left_button = $LeftMapNav
@onready var right_button = $RightMapNav
@onready var label = $MapLabel
@onready var selected_map = options[current_index]

func _ready():
	update_display()

func update_display():
	display.texture = selected_map.display_image
	label.text = selected_map.name

func _on_left_map_nav_pressed() -> void:
	current_index = (current_index - 1 + options.size()) % options.size()
	update_display()

func _on_right_map_nav_pressed() -> void:
	current_index = (current_index + 1) % options.size()
	update_display()
