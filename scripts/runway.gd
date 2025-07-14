extends Node3D

@export var runway_type := 0 # 0 for takeoff, 1 for landing

func _on_area_3d_body_entered(_body: Node3D) -> void:
	if runway_type == 0: # Either taking off or landing
		Global.plane_state = 0
	if runway_type == 1:
		Global.plane_state = 2 # Landing

func _on_area_3d_body_exited(_body: Node3D) -> void:
	Global.plane_state = 1 # In air
