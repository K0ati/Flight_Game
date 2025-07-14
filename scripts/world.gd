# res://world.gd
extends Node3D

@export var plane : Node3D

@onready var win_screen = $HUD/Win
@onready var lose_screen = $HUD/Lose
@onready var attitude = $InstrumentPanel/AttitudeIndicator
@onready var altimeter = $InstrumentPanel/Altimeter
@onready var compass = $InstrumentPanel/Compass
@onready var airspeed = $InstrumentPanel/Airspeed
@onready var plane_body = plane.plane_scene

func _ready() -> void:
	Global.coins = 0 
	win_screen.hide()
	$Environment.add_child(Global.selected_map.scene.instantiate()) # Map

func _process(delta):
	var pitch = plane_body.rotation.x
	var roll = plane_body.rotation.z
	attitude.update_pitch(pitch)
	attitude.update_roll(roll)
	altimeter.update_altitude(plane_body.position.y)
	compass.update_direction(plane_body.rotation.y)
	airspeed.update_speed(plane.forward_speed, plane.min_flight_speed, plane.max_flight_speed)
	#if Global.plane_state == 2:
		#win_screen.show()

func _on_reset_button_pressed() -> void:
	plane_body.visible = true
	Global.load_scene("res://scenes/airplane_hangar.tscn")

func _on_plane_win() -> void:
	win_screen.show()

func _on_plane_lose() -> void:
	lose_screen.show()
	plane_body.visible = false
