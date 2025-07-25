extends Node3D

@export var offset := Vector3.ZERO
@export var joystick := Node2D
@export var throttle := Node2D

@onready var floor_ray := $FloorRay
@onready var front_ray := $DirectionalRays/FrontRay
@onready var right_ray := $DirectionalRays/RightRay
@onready var left_ray  := $DirectionalRays/LeftRay

@onready var central_ray_node := $DirectionalRays
@onready var camera := $PlaneCamera
@onready var ray_timer := $RayTimer
@onready var explosion := $Explosion

@onready var plane_scene: CharacterBody3D = null
@onready var airplane_sfx: AudioStreamPlayer = $AirplaneSFX

const GRAVITY: float = 9.8
const MAX_FALL_SPEED: float = 50.0

var min_flight_speed := 20.0 # While in Air
var max_flight_speed := 50.0
var turn_speed := 0.75
var turn_input := 0.0
var pitch_speed := 0.7
var pitch_input := 0.0
var level_speed := 3.0
var throttle_delta := 50.0 # Throttle change speed
var acceleration := 10.0
var forward_speed := 0.0 # Current
var target_speed := 0.0
var lerp_speed := 3.0
var terminal_velocity := 100
var weight := 1.0

var flight_over := false
var fuel_empty := false
var grounded := false

signal win
signal lose

func _ready() -> void:
	var plane_resource: Plane_Class = Global.selected_plane
	front_ray.target_position.z = -plane_resource.ray_length
	explosion.rad = plane_resource.explosion_radius
	explosion.update_explosion()
	global_position = Global.selected_map.starting_coords

	plane_scene = plane_resource.mesh.instantiate()
	plane_scene.rotation.y = deg_to_rad(Global.selected_map.starting_rotation)
	add_child(plane_scene)
	plane_scene.add_to_group("player")

func get_input(delta: float) -> void: # Flight Controls
	if flight_over:
		return
	pitch_input = 0 # Default leveling
	if not grounded:
		if joystick.posVector.y > 0.3:
			pitch_input -= abs(joystick.posVector.y)
		else:
			pitch_input -= Input.get_action_strength("pitch_down")
	if forward_speed >= min_flight_speed or not grounded:
		if joystick.posVector.y < -0.3:
			pitch_input += abs(joystick.posVector.y)
		else:
			pitch_input += Input.get_action_strength("pitch_up")
	turn_input = Input.get_axis("roll_right", "roll_left") - joystick.posVector.x

	if fuel_empty:
		return
	var multiplier := 0.5 if abs(throttle.stage) == 1 else 1.0 # For intermediate touchscreen throttle
	if Input.is_action_pressed("throttle_up") or throttle.stage > 0:
		target_speed = min(forward_speed + throttle_delta * delta * multiplier, max_flight_speed)
	if Input.is_action_pressed("throttle_down") or throttle.stage < 0:
		var limit := 0.0 if grounded else min_flight_speed
		target_speed = max(forward_speed - throttle_delta * delta * multiplier, limit)

func _physics_process(delta: float) -> void: # Flight Implementation
	floor_ray.global_position = plane_scene.global_position
	get_input(delta)

	plane_scene.rotate(plane_scene.basis.x.normalized(), pitch_input * pitch_speed * delta) # Pitch
	plane_scene.rotate(Vector3.UP, turn_input * turn_speed * delta) # Turn
	
	central_ray_node.position = plane_scene.position
	central_ray_node.rotation = plane_scene.rotation
	explosion.position = central_ray_node.position

	# Crashing
	if front_ray.is_colliding() or right_ray.is_colliding() or left_ray.is_colliding():
		explosion.explode()
		set_physics_process(false)
		lose.emit()
		flight_over = true
	
	if not flight_over and forward_speed > 10:
		if airplane_sfx.playing:
			airplane_sfx.volume_db = -25 + forward_speed / max_flight_speed * 15
		else:
			airplane_sfx.play() 
	else:
		airplane_sfx.stop()
	# Landing
	if floor_ray.is_colliding():
		plane_scene.rotation.x = lerp(plane_scene.rotation.x, floor_ray.get_collision_normal().x, lerp_speed * delta)
		plane_scene.rotation.z = lerp(plane_scene.rotation.z, floor_ray.get_collision_normal().z, lerp_speed * delta)
		plane_scene.velocity.y -= 1
		grounded = true
	else:
		grounded = false
		plane_scene.rotation.z = lerpf(plane_scene.rotation.z, turn_input, level_speed * delta * .75) # Roll

	# Fuel empty conditions
	if fuel_empty:
		target_speed = max(0, target_speed - 5 * delta)
		weight += 0.7
		if not grounded:
			plane_scene.rotation.x = lerp(plane_scene.rotation.x, -PI/3, weight * .01 * delta)
	
	if Global.plane_state == 2: # Facilitate landing
		target_speed = lerpf(target_speed, 0.0, 0.05)
		plane_scene.rotation.x = lerp(plane_scene.rotation.x, 0.0, 0.1)
		if not floor_ray.is_colliding():
			plane_scene.global_position.y -= 5 * delta
	
	# Move
	forward_speed = lerpf(forward_speed, target_speed, acceleration * delta)
	plane_scene.velocity = -plane_scene.basis.z * forward_speed
	plane_scene.velocity.y = max(plane_scene.velocity.y - 9.8 * weight * delta, -MAX_FALL_SPEED)
	
	if not flight_over:
		plane_scene.move_and_slide()

	# Camera alignment
	var camera_target: Transform3D = plane_scene.global_transform.translated(plane_scene.global_transform.basis * offset)
	camera.global_transform = camera.global_transform.interpolate_with(camera_target, lerp_speed * delta)
	camera.look_at(plane_scene.global_transform.origin)

	# Win Conditions
		
	if Global.plane_state == 2 and forward_speed < 1 and not flight_over:
		win.emit()
		flight_over = true
