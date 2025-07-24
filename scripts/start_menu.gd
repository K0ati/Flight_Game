extends Control

@onready var joystick_button: Button = $JoystickButton
@onready var airplane_img: TextureRect = $AirplaneIMG
@onready var start_anim: AnimationPlayer = $StartAnim

var settings_displayed: bool = false
var joystick_mode: bool = false

func _ready() -> void:
	joystick_button.visible = false
	start_anim.play("start_menu_anim")

func _on_settings_button_pressed() -> void:
	settings_displayed = not settings_displayed
	joystick_button.visible = not joystick_button.visible
	airplane_img.visible = not airplane_img.visible

func _on_joystick_button_pressed() -> void:
	joystick_mode = not joystick_mode
	joystick_button.text = "Joystick Mode" if joystick_mode else "Keyboard Mode"
	Global.joystick_mode = joystick_mode

func _on_start_button_pressed() -> void:
	Global.load_scene("res://scenes/airplane_hangar.tscn")

func _on_exit_button_pressed() -> void:
	get_tree().quit()
