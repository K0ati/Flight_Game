extends CanvasLayer

@export var plane : Node3D
@onready var plane_body = plane.plane_scene

@onready var altitude  = $Gauges/AltitudeIndicator
@onready var altimeter = $Gauges/Altimeter
@onready var compass   = $Gauges/Compass
@onready var airspeed  = $Gauges/Airspeed

@onready var min_label  = $Indicators/Timer/Min
@onready var sec_label  = $Indicators/Timer/Sec
@onready var coin_label = $Indicators/CoinCounter/CoinLabel
@onready var fuel_bar   = $Indicators/FuelBar

@onready var lose_screen = $GameScreens/Lose
@onready var win_screen  = $GameScreens/Win
@onready var bounds_screen = $GameScreens/OutBounds

@onready var bounds_timer = $GameScreens/OutBounds/Timer

var max_fuel = 20 # length of flight in seconds if at full speed
var current_fuel = max_fuel
var timer_running = true
var time = 0.0
var final_time = ""
var out_of_bounds := false


func _ready():
	win_screen.hide()
	lose_screen.hide()
	bounds_screen.hide()

	$TouchControls/Joystick.visible = Global.joystick_mode # If joystick mode, then show
	$TouchControls/Throttle.visible = Global.joystick_mode

func run_timer(delta: float):
	time += delta
	sec_label.text = "%02d" % int(fmod(time, 60))
	min_label.text = "%02d:" % int(fmod(time, 3600) / 60)
	final_time =   min_label.text + sec_label.text

func _process(delta: float):
	var pitch = plane_body.rotation.x
	var roll = plane_body.rotation.z
	altitude.update_pitch(pitch)
	altitude.update_roll(roll)
	altimeter.update_altitude(plane_body.position.y)
	compass.update_direction(plane_body.rotation.y)
	airspeed.update_speed(plane.forward_speed, plane.min_flight_speed, plane.max_flight_speed)

	coin_label.text = str(Global.coins)	

	if (timer_running):
		run_timer(delta)
		current_fuel -= delta * plane.forward_speed / plane.max_flight_speed
		fuel_bar.value = current_fuel / max_fuel * 100
		if fuel_bar.value <= 0:
			plane.fuel_empty = true

func _on_bounds_body_exited(body: Node3D) -> void:
	print("exited")
	out_of_bounds = true
	bounds_screen.show()
	$GameScreens/OutBounds/AnimationPlayer.play("blink")
	bounds_timer.start()

func _on_bounds_body_entered(body: Node3D) -> void:
	print("entered")
	if bounds_timer.time_left > 0:
		bounds_timer.stop()
		bounds_screen.hide()
		out_of_bounds = false
		print("done")

func _on_plane_win() -> void:
	$GameScreens/Win/ColorRect/VBoxContainer/Time.text = "Time Taken:\n" + final_time
	timer_running = false
	win_screen.show()

func _on_plane_lose() -> void:
	print("lost")
	lose_screen.show()
	timer_running = false
	plane_body.visible = false

func _on_timer_timeout() -> void:
	if not plane.flight_over:
		plane.explosion.explode()
		plane.flight_over = true
		plane_body.hide()
	bounds_screen.hide()
	lose_screen.show()
