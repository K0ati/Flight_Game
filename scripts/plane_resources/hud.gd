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

const MAX_FUEL = 5 # length of flight in seconds
var current_fuel = MAX_FUEL
var timer_running = true
var time = 0.0
var final_time = ""

func _ready():
	win_screen.hide()
	lose_screen.hide()
	$TouchControls/Joystick.visible = Global.joystick_mode # If joystick mode, then show
	$TouchControls/Throttle.visible = Global.joystick_mode

func run_timer(delta):
	time += delta
	sec_label.text = "%02d" % int(fmod(time, 60))
	min_label.text = "%02d:" % int(fmod(time, 3600) / 60)
	final_time =   min_label.text + sec_label.text

func _process(delta):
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
		current_fuel -= delta
		fuel_bar.value = current_fuel / MAX_FUEL * 100
		if fuel_bar.value <= 0:
			plane.fuel_empty = true

func _on_plane_win() -> void:
	$GameScreens/Win/ColorRect/VBoxContainer/Time.text = "Time Taken:\n" + final_time
	timer_running = false
	win_screen.show()

func _on_plane_lose() -> void:
	print("lost")
	lose_screen.show()
	timer_running = false
	plane_body.visible = false
