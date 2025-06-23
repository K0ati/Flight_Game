extends Node3D

@onready var camera = $Camera3D
@onready var target = $DC3
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_play_button_pressed() -> void:
	$HangarRoom.hide()
	$Camera3D.current = false
	if $Planes/WrightFlyer1.visible == true:
		$Planes/WrightFlyer1/CameraPivot/Camera3D.current = true
	elif $Planes/DC3.visible == true:
		$Planes/DC3/CameraPivot/DC3MainCam.current = true
	elif $Planes/Boeing787.visible == true:
		$Planes/Boeing787/CameraPivot/Camera3D.current = true
	$MainUI.hide()
	
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)


func _on_right_arrow_pressed() -> void:
	if $MainUI/PlaneLabel.text == "Wright Flyer":
		$MainUI/PlaneLabel.text = "Douglas DC-3"
		$Planes/WrightFlyer1.hide()
		$Planes/WrightFlyer1/WrightCollision1.disabled = true
		$Planes/WrightFlyer1/WrightCollision2.disabled = true
		$Planes/DC3.show()
		$Planes/DC3/DouglasCollision.disabled = false
		$Planes/DC3.position = Vector3(0, 0, 0)
	elif $MainUI/PlaneLabel.text == "Douglas DC-3":
		$MainUI/PlaneLabel.text = "Boeing-787"
		$Planes/DC3.hide()
		$Planes/DC3/DouglasCollision.disabled = true
		$Planes/Boeing787.show()
		$Planes/Boeing787/BoeingCollision.disabled = false
		$Planes/Boeing787.position = Vector3(0, 0, 0)
	
func _on_left_arrow_pressed() -> void:
	if $MainUI/PlaneLabel.text == "Douglas DC-3":
		$MainUI/PlaneLabel.text = "Wright Flyer"
		$Planes/WrightFlyer1.show()
		$Planes/WrightFlyer1/WrightCollision1.disabled = false
		$Planes/WrightFlyer1/WrightCollision2.disabled = false
		$Planes/DC3.hide()
		$Planes/DC3/DouglasCollision.disabled = true
		$Planes/WrightFlyer1.position = Vector3(0, 0, 0)
	elif $MainUI/PlaneLabel.text == "Boeing-787":
		$MainUI/PlaneLabel.text = "Douglas DC-3"
		$Planes/DC3.show()
		$Planes/DC3/DouglasCollision.disabled = false
		$Planes/Boeing787.hide()
		$Planes/Boeing787/BoeingCollision.disabled = true
		$Planes/DC3.position = Vector3(0, 0, 0)
