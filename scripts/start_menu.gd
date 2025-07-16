extends Control

@onready var joystick_button := $JoystickButton
var settings_displayed := false
var joystick_mode := false

func _ready() -> void:
	$StartAnim.play("start_menu_anim")

func _on_start_button_pressed() -> void:
	Global.load_scene("res://scenes/airplane_hangar.tscn")

func _on_settings_button_pressed() -> void:
	if settings_displayed:
		joystick_button.visibile = true
		$AirplaneIMG.show()
	else:
		joystick_button.show()
		$AirplaneIMG.hide()
	settings_displayed = !settings_displayed


func _on_joystick_button_pressed() -> void:
	joystick_mode = !joystick_mode
	if joystick_mode:
		joystick_button.text = "Joystick Mode"
	else:
		joystick_button.text = "Keyboard Mode"
	Global.joystick_mode = joystick_mode
