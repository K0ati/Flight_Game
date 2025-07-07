extends Control

@export var hangar : Node3D
@export var specs_label: Label
@export var label_1: Label # Date
@export var label_2: Label # Inventor
@export var label_3: Label # Wingspan
@export var label_4: Label # Speed
@export var label_5: Label # Weight

func _process(delta: float) -> void:
	specs_label.text = hangar.selected_plane.plane_name + " Information"
	label_1.text = "Date: " + hangar.selected_plane.date
	label_2.text = "Inventor: " + hangar.selected_plane.inventor
	label_3.text = "Wingspan: " + hangar.selected_plane.wingspan
	label_4.text = "Top Speed: " + str(hangar.selected_plane.speed)
	label_5.text = "Weight: " + str(hangar.selected_plane.weight)
	
	#edit check
	# did ts work?
