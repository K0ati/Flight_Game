# res://world.gd
extends Node3D

@export var plane : Node3D

@onready var win_screen = $HUD/WinScreen
@onready var attitude = $HUD/InstrumentPanel/AttitudeIndicator
@onready var altimeter = $HUD/InstrumentPanel/Altimeter
@onready var compass = $HUD/InstrumentPanel/Compass
@onready var airspeed = $HUD/InstrumentPanel/Airspeed
@onready var plane_body = plane.plane_scene

var time: float = 0.0
var minutes: int = 0
var seconds: int = 0
var timer_running = true
var final_time = ""

func _ready() -> void:
	Global.coins = 0 
	win_screen.hide()
	$Environment.add_child(Global.selected_map.scene.instantiate()) # Map

func run_timer(delta):
	# Timer Updates
	time += delta
	seconds = int(fmod(time, 60))
	minutes = int(fmod(time, 3600) / 60)
	$HUD/Timer/Min.text = "%02d:" % minutes
	$HUD/Timer/Sec.text = "%02d" % seconds
	final_time = ("%02d:" % minutes) + ("%02d" % seconds)

func _process(delta):
	var pitch = plane_body.rotation.x
	var roll = plane_body.rotation.z
	attitude.update_pitch(pitch)
	attitude.update_roll(roll)
	altimeter.update_altitude(plane_body.position.y)
	compass.update_direction(plane_body.rotation.y)
	airspeed.update_speed(plane.forward_speed, plane.min_flight_speed, plane.max_flight_speed)

	if (timer_running):
		run_timer(delta)

func _on_reset_button_pressed() -> void:
	Global.load_scene("res://scenes/airplane_hangar.tscn")

func _on_plane_win() -> void:
	$HUD/WinScreen/ColorRect/VBoxContainer/Time.text = "Time Taken:\n" + final_time
	timer_running = false
	win_screen.show()
