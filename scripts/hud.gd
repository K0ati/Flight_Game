extends CanvasLayer

@export var plane : Node3D
@onready var plane_body : CharacterBody3D = plane.plane_scene

@onready var altimeter := $Gauges/Altimeter
@onready var compass   := $Gauges/Compass
@onready var airspeed  := $Gauges/Airspeed

@onready var timer: Panel = $Indicators/Timer
@onready var min_label  := $Indicators/Timer/Min
@onready var sec_label  := $Indicators/Timer/Sec
@onready var coin_label := $Indicators/CoinCounter/CoinLabel
@onready var fuel_bar   := $Indicators/FuelBar

@onready var lose_screen := $GameScreens/Lose
@onready var win_screen  := $GameScreens/Win
@onready var bounds_screen := $GameScreens/OutBounds
@onready var bounds_timer := $GameScreens/OutBounds/Timer

@onready var joystick: Node2D = $TouchControls/Joystick
@onready var time_label: Label = $GameScreens/Win/VBoxContainer/Time
@onready var stars_label: Label = $GameScreens/Win/VBoxContainer/Stars
@onready var leaderboard: Panel = $GameScreens/Win/VBoxContainer/MarginContainer/Leaderboard
@onready var keyboard: Panel = $GameScreens/Keyboard
@onready var reset_button: Button = $GameScreens/Win/ResetButton

@onready var bounds_animation: AnimationPlayer = $GameScreens/OutBounds/BoundsAnim
@onready var win_animation: AnimationPlayer = $GameScreens/Win/WinAnim
@onready var lose_animation: AnimationPlayer = $GameScreens/Lose/LoseAnim
@onready var tutorial: Panel = $GameScreens/Tutorial

var max_fuel := 20.0 # length of flight in seconds if at full speed
var current_fuel : float = max_fuel
var timer_running := true
var time := 0.0
var final_time := ""
var out_of_bounds := false

func _ready() -> void:
	joystick.visible = Global.joystick_mode # If joystick mode, then show
	keyboard.visible = false

func run_timer(delta: float) -> void:
	time += delta
	sec_label.text = "%02d" % int(fmod(time, 60))
	min_label.text = "%02d:" % int(fmod(time, 3600) / 60)
	final_time =   min_label.text + sec_label.text

func _process(delta: float) -> void:
	var pitch := plane_body.rotation.x
	var roll := plane_body.rotation.z
	altimeter.update_altitude(plane_body.position.y)
	compass.update_direction(plane_body.rotation.y)
	airspeed.update_speed(plane.forward_speed, plane.min_flight_speed, plane.max_flight_speed)
	coin_label.text = str(Global.coins)

	reset_button.disabled = true if keyboard.visible else false

	if (timer_running):
		run_timer(delta)
		current_fuel -= delta * (plane.forward_speed + 20) / plane.max_flight_speed
		fuel_bar.value = current_fuel / max_fuel * 100
		if fuel_bar.value <= 0:
			plane.fuel_empty = true
		if Global.fuel_boost > 0:
			current_fuel = clamp(current_fuel + Global.fuel_boost, 0, max_fuel)
			Global.fuel_boost = 0.0

func _on_bounds_body_exited(_body: Node3D) -> void:
	if not bounds_timer.is_inside_tree():
		print("Scene exited before bounds timer end")
		return
	out_of_bounds = true
	bounds_timer.start()
	bounds_animation.play("blink")

func _on_bounds_body_entered(_body: Node3D) -> void:
	if bounds_timer.time_left > 0:
		bounds_timer.stop()
		bounds_animation.stop()
		out_of_bounds = false

func _on_plane_win() -> void:
	print("Plane Landed Successfully")

	time_label.text = "Final Time: " + final_time
	stars_label.text = "Total Points: " + str(Global.coins)

	timer_running = false
	win_animation.play("fade_in")
	leaderboard.get_top()

func _on_plane_lose() -> void:
	print("Crashed")

	timer_running = false
	plane_body.visible = false

	lose_animation.play("fade_in")


func _on_timer_timeout() -> void:
	if not plane.flight_over:
		plane.explosion.explode()
		plane.flight_over = true
		plane_body.visible = false

	bounds_animation.stop()
	lose_animation.play("fade_in")


func _on_button_pressed() -> void:
	tutorial.visible = false
