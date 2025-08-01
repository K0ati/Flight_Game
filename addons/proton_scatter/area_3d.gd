extends Area3D
@onready var panel: PanelContainer = $CanvasLayer/Panel

func _on_body_entered(body: Node3D) -> void:
	if Global.selected_plane.plane_name == "Wright Flyer":
		panel.visible = true
