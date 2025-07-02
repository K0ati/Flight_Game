extends Node3D

# Can't fly below this speed
var min_flight_speed := 12
# Maximum airspeed
var max_flight_speed := 80
# Turn rate
var turn_speed := 0.75
# Climb/dive rate
var pitch_speed := 0.7
# Wings "autolevel" speed
var level_speed := 3.0
# Throttle change speed
var throttle_delta := 50
# Acceleration/deceleration
var acceleration := 8.0

# Current speed
var forward_speed := 0
# Throttle input speed
var target_speed := 0
# Lets us change behavior when grounded
var grounded = false

var turn_input := 0
var pitch_input := 0
var target = null
var xform: Transform3D

@onready var ray = $Ray
@onready var camera = $Camera3D
@onready var plane_scene: CharacterBody3D = null 
@export var lerp_speed = 3.0
@export var offset = Vector3.ZERO

func _ready():
	plane_scene = Global.selected_plane.mesh.instantiate()
	add_child(plane_scene)

func get_input(delta):
	# Throttle input
	if Input.is_action_pressed("throttle_up"):
		target_speed = min(forward_speed + throttle_delta * delta, max_flight_speed)
	if Input.is_action_pressed("throttle_down"):
		var limit = 0 if grounded else min_flight_speed
		target_speed = max(forward_speed - throttle_delta * delta, limit)

	# Turn (roll/yaw) input WHEN GROUNDED
	turn_input = Input.get_axis("roll_right", "roll_left")
	if forward_speed <= 0.5:
		turn_input = 0

	# Pitch (climb/dive) input
	pitch_input = 0
	if not grounded:
		pitch_input -= Input.get_action_strength("pitch_down")
	if forward_speed >= min_flight_speed:
		pitch_input += Input.get_action_strength("pitch_up")

func _physics_process(delta):
	ray.global_position = plane_scene.global_position
	get_input(delta)
	plane_scene.transform.basis = plane_scene.transform.basis.rotated(plane_scene.transform.basis.x, pitch_input * pitch_speed * delta)
	plane_scene.transform.basis = plane_scene.transform.basis.rotated(Vector3.UP, turn_input * turn_speed * delta)
	
	# Bank when turning
	if grounded:
		plane_scene.rotation.z = lerp(plane_scene.rotation.x, ray.get_collision_normal().z, lerp_speed * delta)
	else:
		plane_scene.rotation.z = lerpf(plane_scene.rotation.z, turn_input, level_speed * delta * .75)

	# Accelerate/decelerate
	forward_speed = lerpf(forward_speed, target_speed, acceleration * delta)
	
	# Movement is always forward
	plane_scene.velocity = -plane_scene.transform.basis.z * forward_speed
	
	# Landing
	if ray.is_colliding():
		plane_scene.rotation.x = lerp(plane_scene.rotation.x, ray.get_collision_normal().x, lerp_speed * delta)
		if not grounded:
			grounded = true
	else:
		grounded = false
	plane_scene.move_and_slide()
	
	# Camera alignment
	var camera_target: Transform3D = plane_scene.global_transform.translated(plane_scene.global_transform.basis * offset)
	camera.global_transform = camera.global_transform.interpolate_with(camera_target, lerp_speed * delta)
	camera.look_at(plane_scene.global_transform.origin)
