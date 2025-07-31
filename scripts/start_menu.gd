extends Control

@onready var airplane_img: TextureRect = $AirplaneIMG
@onready var start_anim: AnimationPlayer = $StartAnim
@onready var lb: PanelContainer = $StartLeaderboard


func _ready() -> void:
	start_anim.play("start_menu_anim")

func _on_lb_button_pressed() -> void:
	lb.visible = not lb.visible

func _on_start_button_pressed() -> void:
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	Global.load_scene("res://scenes/airplane_hangar.tscn")

func _on_exit_button_pressed() -> void:
	get_tree().quit()
