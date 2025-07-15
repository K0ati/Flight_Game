extends Node3D

@export var offset = Vector3.ZERO
@export var joystick = Node2D
@export var throttle = Node2D

@onready var floor_ray = $FloorRay
@onready var front_ray = $DirectionalRays/FrontRay
@onready var right_ray = $DirectionalRays/RightRay
@onready var left_ray = $DirectionalRays/LeftRay
@onready var central_ray_node = $DirectionalRays
@onready var camera = $PlaneCamera
@onready var ray_timer = $RayTimer
@onready var explosion = $Explosion
@onready var plane_scene: CharacterBody3D = null

var min_flight_speed := 10 # To lift off
var max_flight_speed := 80
var turn_speed := 0.75
var turn_input = 0
var pitch_speed := 0.7
var pitch_input = 0
var level_speed := 3.0
var throttle_delta = 50 # Throttle change speed
var acceleration := 15.0
var forward_speed = 0 # Current
var target_speed = 0
var lerp_speed = 3.0
var terminal_velocity = 100

const GRAVITY: float = 9.8
const MAX_FALL_SPEED: float = 50.0

var flight_over = false
var fuel_empty = false
var grounded = false

signal win
signal lose

func _ready():
	front_ray.target_position.z = -Global.front_ray_length
	explosion.rad = Global.explosion_radius
	explosion.update_explosion()
	ray_timer.timeout.connect(_on_ray_timer_timeout)
	global_position = Global.selected_map.starting_coords

	plane_scene = Global.selected_plane.mesh.instantiate()
	plane_scene.rotation.y = deg_to_rad(Global.selected_map.starting_rotation)
	add_child(plane_scene)
	plane_scene.add_to_group("player")

func _on_ray_timer_timeout():
	var origin = front_ray.global_transform.origin
	var direction = -front_ray.global_transform.basis.z
	var target = origin + direction * front_ray.target_position.length()
	#print("Ray origin: ", origin)
	#print("Ray target: ", target)
	#print("-------------------")

func get_input(delta): # Flight Controls
	if Global.joystick_mode == false: # -------------------------- KEYBOARD Mode
		if Input.is_action_pressed("throttle_up"):
			target_speed = min(forward_speed + throttle_delta * delta, max_flight_speed)
		if Input.is_action_pressed("throttle_down"):
			var limit = 0 if grounded else min_flight_speed
			target_speed = max(forward_speed - throttle_delta * delta, limit)
		pitch_input = 0 # Default leveling
		if not grounded:
			pitch_input -= Input.get_action_strength("pitch_down")
		if forward_speed >= min_flight_speed:
			pitch_input += Input.get_action_strength("pitch_up")
		turn_input = Input.get_axis("roll_right", "roll_left")	
	else: # ------------------------------------------------------ JOYSTICK Mode
		if throttle.posVector.y < -0.3:
			target_speed = min(forward_speed + throttle_delta * delta, max_flight_speed)
		if throttle.posVector.y > 0.3:
			var limit = 0 if grounded else min_flight_speed
			target_speed = max(forward_speed - throttle_delta * delta, limit)
		pitch_input = 0 # Default leveling
		if not grounded and joystick.posVector.y > 0.3:
			pitch_input -= abs(joystick.posVector.y)
		if forward_speed >= min_flight_speed and joystick.posVector.y < -0.3:
			pitch_input += abs(joystick.posVector.y)
		turn_input = -joystick.posVector.x

func _physics_process(delta): # Flight Implementation
	floor_ray.global_position = plane_scene.global_position
	get_input(delta)

	plane_scene.rotate(plane_scene.basis.x.normalized(), pitch_input * pitch_speed * delta) # Pitch
	plane_scene.rotate(Vector3.UP, turn_input * turn_speed * delta) # Turn
	plane_scene.rotation.z = lerpf(plane_scene.rotation.z, turn_input, level_speed * delta * .75) # Roll
	
	central_ray_node.position = plane_scene.position
	central_ray_node.rotation = plane_scene.rotation
	explosion.position = central_ray_node.position

	# Crashing
	if front_ray.is_colliding() or right_ray.is_colliding() or left_ray.is_colliding():
		explosion.explode()
		#if front_ray.is_colliding():
			#print("Front hit")
		#elif left_ray.is_colliding():
			#print("Left hit")
		#elif right_ray.is_colliding():
			#print("Right hit")
		set_physics_process(false)
		lose.emit()
		flight_over = true

	# Landing
	if floor_ray.is_colliding():
		plane_scene.rotation.x = lerp(plane_scene.rotation.x, floor_ray.get_collision_normal().x, lerp_speed * delta)
		plane_scene.rotation.z = lerp(plane_scene.rotation.z, floor_ray.get_collision_normal().z, lerp_speed * delta)
		plane_scene.velocity.y -= 1
		grounded = true
	else:
		grounded = false
	
	# Move
	#if fuel_empty:
		#plane_scene.velocity += Vector3(0,-10,0)
		#plane_scene.rotation.x = lerp(plane_scene.rotation.x, -PI/2, 1 * delta)
		#forward_speed = lerpf(forward_speed, terminal_velocity, 1 * delta)
		#plane_scene.velocity = -plane_scene.transform.basis.z * forward_speed
		#plane_scene.move_and_slide()

	forward_speed = lerpf(forward_speed, target_speed, acceleration * delta)
	plane_scene.velocity.x = -plane_scene.basis.z.x * forward_speed
	plane_scene.velocity.z = -plane_scene.basis.z.z * forward_speed

	plane_scene.velocity.y += .5 * clamp(plane_scene.rotation.y, 0.0, 1.0)
	plane_scene.velocity.y -= GRAVITY * delta
	print(clamp(plane_scene.rotation.y, 0.0, 1.0))
	if not grounded:
		plane_scene.velocity.y = max(plane_scene.velocity.y, -MAX_FALL_SPEED)
	plane_scene.move_and_slide()


	# Camera alignment
	var camera_target: Transform3D = plane_scene.global_transform.translated(plane_scene.global_transform.basis * offset)
	camera.global_transform = camera.global_transform.interpolate_with(camera_target, lerp_speed * delta)
	camera.look_at(plane_scene.global_transform.origin)

	# Conditions
	if Global.plane_state == 2 and forward_speed < 1 and not flight_over:
		win.emit()
		flight_over = true
