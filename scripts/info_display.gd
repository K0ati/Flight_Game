extends Control

@export var hangar : Node3D

func _process(delta: float) -> void:
	$VBoxContainer/Date.text = hangar.selected_plane.date
	$VBoxContainer/Inventor.text = hangar.selected_plane.inventor
	$VBoxContainer/Wingspan.text = hangar.selected_plane.wingspan
	$VBoxContainer/Speed.text = str(hangar.selected_plane.speed)
	$VBoxContainer/Weight.text = str(hangar.selected_plane.weight)
