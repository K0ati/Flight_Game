extends Node3D
@export var Border : float
@export var player : Node3D
@export var show_distance := 100.0
@export var border_array : Array[CollisionObject3D]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#$WorldBorder/BorderPosX.shape.plane.d = -PosXBorder
	#$WorldBorder/BorderNegX.shape.plane.d = -NegXBorder
	#$WorldBorder/BorderPosZ.shape.plane.d = -PosZBorder
	#$WorldBorder/BorderNegZ.shape.plane.d = -NegZBorder
	#$WorldBorder/BorderPosX/VisualPosX.position.x = PosXBorder
	#$WorldBorder/BorderPosX/VisualPosX.mesh.size.z = PosXBorder * 2
	#$WorldBorder/BorderNegX/VisualNegX.position.x = -NegXBorder
	#$WorldBorder/BorderNegX/VisualNegX.mesh.size.z = NegXBorder * 2
	#$WorldBorder/BorderPosZ/VisualPosZ.position.z = PosZBorder
	#$WorldBorder/BorderPosZ/VisualPosZ.mesh.size.x = PosZBorder * 2
	#$WorldBorder/BorderNegZ/VisualNegZ.position.z = -NegZBorder
	#$WorldBorder/BorderNegZ/VisualNegZ.mesh.size.x = NegZBorder * 2

func _process(_delta: float) -> void:
	for border in border_array:
		var dist : float = player.global_position.distance_to(border.global_position)
		
		#if dist > 100.0:
			#color.a = 0.0
			#mesh.material.albedo_color = color
		#else: 
			#color.a = 0.4 - (dist - 0) / 250
			#mesh.material.albedo_color = color
