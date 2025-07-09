extends Node3D
@export var PosXBorder : float
@export var NegXBorder : float
@export var PosZBorder : float
@export var NegZBorder : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$WorldBorder/BorderPosX.shape.plane.d = -PosXBorder
	$WorldBorder/BorderNegX.shape.plane.d = -NegXBorder
	$WorldBorder/BorderPosZ.shape.plane.d = -PosZBorder
	$WorldBorder/BorderNegZ.shape.plane.d = -NegZBorder
	$WorldBorder/BorderPosX/VisualPosX.position.x = PosXBorder
	$WorldBorder/BorderPosX/VisualPosX.mesh.size.z = PosXBorder * 2
	$WorldBorder/BorderNegX/VisualNegX.position.x = -NegXBorder
	$WorldBorder/BorderNegX/VisualNegX.mesh.size.z = NegXBorder * 2
	$WorldBorder/BorderPosZ/VisualPosZ.position.z = PosZBorder
	$WorldBorder/BorderPosZ/VisualPosZ.mesh.size.x = PosZBorder * 2
	$WorldBorder/BorderNegZ/VisualNegZ.position.z = -NegZBorder
	$WorldBorder/BorderNegZ/VisualNegZ.mesh.size.x = NegZBorder * 2
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
