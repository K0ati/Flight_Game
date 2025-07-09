extends Control

@export var plane : Node3D

@onready var attitude = $AttitudeIndicator
@onready var altimeter = $Altimeter
@onready var compass = $Compass
@onready var airspeed = $Airspeed
@onready var plane_body = plane.plane_scene

func _process(delta):
	var pitch = plane_body.rotation.x
	var roll = plane_body.rotation.z
	attitude.update_pitch(pitch)
	attitude.update_roll(roll)
	altimeter.update_altitude(plane_body.position.y)
	compass.update_direction(plane_body.rotation.y)
	airspeed.update_speed(plane.forward_speed, plane.min_flight_speed, plane.max_flight_speed)
