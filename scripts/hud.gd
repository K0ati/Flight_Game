extends CanvasLayer

@export var plane: Node3D
@onready var plane_body: CharacterBody3D = plane.plane_scene

@onready var altimeter: CenterContainer = %Altimeter
@onready var compass: CenterContainer = %Compass
@onready var airspeed: CenterContainer = %Airspeed
@onready var fuel_bar: ProgressBar = %FuelBar
@onready var coin_label: Label = %CoinLabel
@onready var joystick: Node2D = %Joystick
@onready var throttle: Node2D = %Throttle
@onready var time_label: Label = %TimeLabel
@onready var points_label: Label = %PointsLabel
@onready var exit_button: Button = %ExitButton
@onready var bounds_timer: Timer = %BoundsTimer

@onready var win_screen: PanelContainer = %WinScreen
@onready var lose_screen: PanelContainer = %LoseScreen
@onready var tutorial: PanelContainer = %Tutorial
@onready var bounds_anim: AnimationPlayer = %BoundsAnim
@onready var win_anim: AnimationPlayer = %WinAnim
@onready var lose_anim: AnimationPlayer = %LoseAnim
@onready var leaderboard: PanelContainer = %Leaderboard
@onready var keyboard: PanelContainer = %Keyboard
@onready var collects: PanelContainer = %Collects
@onready var artifact_info: MarginContainer = %ArtifactInfo
@onready var artifact_title: Label = %Title
@onready var artifact_description: Label = %Description
@onready var border_anim: AnimationPlayer = %BorderAnim
@onready var fuel_anim: AnimationPlayer = %FuelAnim
@onready var fuel_screen: PanelContainer = %FuelScreen

var max_fuel: float = 15.0 # Approx length of flight in seconds
var current_fuel: float = max_fuel
var out_of_bounds: bool = false
var timer_running: bool = true
var time: float = 0.0
var final_time: String = ""

const FUEL_WARNING: float = 5.0

func _ready() -> void:
	joystick.visible = Global.joystick_mode # If joystick mode, then show

func _process(delta: float) -> void:
	altimeter.update_altitude(plane_body.position.y)
	compass.update_direction(plane_body.rotation.y)
	airspeed.update_speed(plane.forward_speed, plane.min_flight_speed, plane.max_flight_speed)
	coin_label.text = str(Global.points)
	
	if current_fuel <= FUEL_WARNING:
		if not fuel_anim.is_playing():
			fuel_anim.play("blink")
	else:
		fuel_anim.stop()
		
	if (timer_running):
		run_timer(delta)
		current_fuel -= delta * (plane.forward_speed + 5) / plane.max_flight_speed
		fuel_bar.value = current_fuel / max_fuel * 100
		plane.fuel_empty = true if fuel_bar.value <= 0 else false
		if Global.fuel_boost > 0:
			current_fuel = clamp(current_fuel + Global.fuel_boost, 0, max_fuel)
			Global.fuel_boost = 0.0
	else:
		artifact_info.visible = collects.collectable_focused
		if not collects.collectable == null:
			artifact_title.text = collects.collectable.collectable_name
			artifact_description.text = collects.collectable.description
		fuel_anim.stop()
		bounds_anim.stop()
	

func run_timer(delta: float) -> void:
	time += delta
	final_time =  ("%02d:" % int(fmod(time, 3600) / 60)) + ("%02d" % int(fmod(time, 60)))

func _on_bounds_body_exited(_body: Node3D) -> void:
	if not bounds_timer.is_inside_tree():
		print("Scene exited before bounds timer end")
		return
	out_of_bounds = true
	bounds_timer.start()
	bounds_anim.play("blink")

func _on_bounds_body_entered(_body: Node3D) -> void:
	if bounds_timer.time_left > 0:
		bounds_timer.stop()
		bounds_anim.stop()
		out_of_bounds = false

func _on_plane_win() -> void:
	print("Plane Landed Successfully")

	time_label.text = "Final Time: " + final_time
	points_label.text = "Total Points: " + str(Global.points)
	collects.show_display()
	timer_running = false
	
	win_anim.play("fade_to_win")
	leaderboard.get_top()

func _on_plane_lose() -> void:
	print("Crashed")

	timer_running = false
	plane_body.visible = false

	lose_anim.play("fade_in")

func _on_timer_timeout() -> void:
	if not plane.flight_over:
		plane.explosion.explode()
		plane.flight_over = true
		plane_body.visible = false

	bounds_anim.stop()
	lose_anim.play("fade_in")

func _on_tutorial_pressed() -> void:
	tutorial.visible = false

func _on_bounds_2_body_exited(_body: Node3D) -> void:
	border_anim.play("fade_in")

func _on_bounds_2_body_entered(_body: Node3D) -> void:
	border_anim.play("fade_out")
