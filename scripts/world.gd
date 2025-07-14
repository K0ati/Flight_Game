# res://world.gd
extends Node3D

@export var plane : Node3D

@onready var win_screen = $HUD/WinScreen
@onready var altitude = $HUD/InstrumentPanel/AltitudeIndicator
@onready var altimeter = $HUD/InstrumentPanel/Altimeter
@onready var compass = $HUD/InstrumentPanel/Compass
@onready var airspeed = $HUD/InstrumentPanel/Airspeed
@onready var min_label = $HUD/Timer/Min
@onready var sec_label = $HUD/Timer/Sec
@onready var fuel_bar = $HUD/FuelBar
@onready var lose_screen = $HUD/Lose
@onready var plane_body = plane.plane_scene

var max_fuel = 100
var current_fuel = max_fuel
var timer_running = true
var time = 0.0
var final_time = ""

func _ready() -> void:
	Global.coins = 0 
	win_screen.hide()
	lose_screen.hide()
	
	$HUD/Joystick.visible = Global.joystick_mode
	$HUD/Throttle.visible = Global.joystick_mode
	$Environment.add_child(Global.selected_map.scene.instantiate()) # Map
	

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

	if (timer_running):
		run_timer(delta)
		current_fuel -= delta
		fuel_bar.value = current_fuel / max_fuel * 100

func _on_reset_button_pressed() -> void:
	plane_body.visible = true
	Global.load_scene("res://scenes/airplane_hangar.tscn")

func _on_plane_win() -> void:
	$HUD/WinScreen/ColorRect/VBoxContainer/Time.text = "Time Taken:\n" + final_time
	timer_running = false
	win_screen.show()

func _on_plane_lose() -> void:
	print("lost")
	lose_screen.show()
	plane_body.visible = false
