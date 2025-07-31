# res://world.gd
extends Node3D

@export var plane_shell : Node3D
@export var map_array : Array[Map_Class]

@onready var environment: Node = $Environment
@onready var plane_body : CharacterBody3D = plane_shell.plane
@onready var tutorial: PanelContainer = %Tutorial

func _ready() -> void:
	tutorial.visible = true
	Global.points = 0 
	environment.add_child(Global.map_array[Global.map_i].scene.instantiate()) # Map

func _on_exit_button_pressed() -> void:
	TransitionScreen.transition()
	await TransitionScreen.on_transition_finished
	Global.load_scene("res://scenes/airplane_hangar.tscn")
