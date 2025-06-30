extends CharacterBody3D

# Can't fly below this speed
var min_flight_speed = 12
# Maximum airspeed
var max_flight_speed = 80
# Turn rate
var turn_speed = 0.75
# Climb/dive rate
var pitch_speed = 0.7
# Wings "autolevel" speed
var level_speed = 3.0
# Throttle change speed
var throttle_delta = 50
# Acceleration/deceleration
var acceleration = 8.0

# Current speed
var forward_speed = 0
# Throttle input speed
var target_speed = 0
# Lets us change behavior when grounded
var grounded = false

var turn_input = 0
var pitch_input = 0

@onready var mesh = $PlaneMesh
@onready var mesh_holder: Node3D = $PlaneMesh  # This is where you'll put the new mesh instance


func _ready():
	if Global.selected_plane:
		# Swap mesh
		if mesh_holder.get_child_count() > 0:
			mesh_holder.get_child(0).queue_free()  # Remove old mesh

		var new_mesh = Global.selected_plane.mesh.instantiate()
		mesh_holder.add_child(new_mesh)
		mesh = new_mesh
		#var shape_node1 = new_mesh.get_node("CollisionShape3D")
		#var target_shape_node1: CollisionShape3D = get_node("CollisionShape3D")
		#var shape_node2 = new_mesh.get_node("CollisionShape3D2")
		#var target_shape_node2: CollisionShape3D = get_node("CollisionShape3D")
#
		#target_shape_node1.shape = shape_node1.shape
		#target_shape_node2.shape = shape_node2.shape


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
	get_input(delta)
	transform.basis = transform.basis.rotated(transform.basis.x, pitch_input * pitch_speed * delta)
	transform.basis = transform.basis.rotated(Vector3.UP, turn_input * turn_speed * delta)
	
	# Bank when turning
	if grounded:
		mesh.rotation.z = 0
	else:
		mesh.rotation.z = lerpf(mesh.rotation.z, -turn_input, level_speed * delta * .75)
	
	# Accelerate/decelerate
	forward_speed = lerpf(forward_speed, target_speed, acceleration * delta)
	
	# Movement is always forward
	velocity = -transform.basis.z * forward_speed
	
	# Landing
	if is_on_floor():
		if not grounded:
			rotation.x = 0
#		velocity.y -= 1
		grounded = true
	else:
		grounded = false
	move_and_slide()
