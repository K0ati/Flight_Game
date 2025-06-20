extends Node3D

@onready var camera = $Camera3D
@onready var target = $DC3
# Called when the node enters the scene tree for the first time.

var input_enabled = false

func _unhandled_input(event):
	if not input_enabled:
		return

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	$HangarRoom.hide()
	$Camera3D.current = false
	$DC3/CameraPivot/DC3MainCam.current = true
	$DC3.position.y += 1
	$MainUI.hide()
	
	input_enabled = true
	
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
