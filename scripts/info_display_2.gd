extends PanelContainer

@export var hangar : Node3D
@export var story_label: Label
@export var label_1: Label # Story

func _process(_delta: float) -> void:
	story_label.text = hangar.selected_plane.story_name
	label_1.text = hangar.selected_plane.story
