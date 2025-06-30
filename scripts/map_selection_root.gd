extends Control

@export var options: Array[Texture2D] # or PackedScenes, strings, etc.
@onready var display = $DisplayContainer
@onready var left_button = $LeftButton
@onready var right_button = $RightButton
@onready var label = $MapLabel

var current_index: int = 0

func _ready():
	update_display()

func update_display():
	# Replace this with your actual display logic (e.g., update TextureRect)
	display.texture = options[current_index]
	match current_index:
		0: label.text = "Modern City"
		1: label.text = "Cartoon City"
		2: label.text = "Farmland"

func _on_left_map_nav_pressed() -> void:
	current_index = (current_index - 1 + options.size()) % options.size()
	update_display()


func _on_right_map_nav_pressed() -> void:
	current_index = (current_index + 1) % options.size()
	update_display()
