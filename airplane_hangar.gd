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
	$DC3/CameraPivot/DC3MainCam.current = true
	$DC3.position.y += 1
	$MainUI.hide()
	
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)


func _on_right_arrow_pressed() -> void:
	if $MainUI/PlaneLabel.text == "Wright Flyer":
		$MainUI/PlaneLabel.text = "Douglas DC-3"
		$DC3/WrightFlyer.hide()
		$DC3/WrightCollision.disabled = true
		$DC3/DouglasDC3.show()
		$DC3/DouglasCollision.disabled = false
	#elif $MainUI/PlaneLabel.text == "Douglas DC-3":
		#$DC3.position.y = $DC3/BoeingCollision.shape.size.y/2 + $Floor.position.y
		#$MainUI/PlaneLabel.text = "Boeing-787"
		#$DC3/DouglasDC3.hide()
		#$DC3/DouglasCollision.disabled = true
		#$DC3/Boeing787.show()
		#$DC3/BoeingCollision.disabled = false
	
func _on_left_arrow_pressed() -> void:
	if $MainUI/PlaneLabel.text == "Douglas DC-3":
		$DC3.position.y = $DC3/WrightCollision.shape.size.y/2 + $Floor.position.y
		$MainUI/PlaneLabel.text = "Wright Flyer"
		$DC3/WrightFlyer.show()
		$DC3/WrightCollision.disabled = false
		$DC3/DouglasDC3.hide()
		$DC3/DouglasCollision.disabled = true
	#elif $MainUI/PlaneLabel.text == "Boeing-787":
		#$MainUI/PlaneLabel.text = "Douglas DC-3"
		#$DC3/DouglasDC3.show()
		#$DC3/DouglasCollision.disabled = false
		#$DC3/Boeing787.hide()
		#$DC3/BoeingCollision.disabled = true
