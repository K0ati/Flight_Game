# res://world.gd
extends Node3D

@export var plane : Node3D
@export var map_array : Array[Map_Class]

@onready var environment: Node = $Environment
@onready var plane_body : CharacterBody3D = plane.plane_scene

func _ready() -> void:
	Global.coins = 0 
	environment.add_child(Global.selected_map.scene.instantiate()) # Map

func _on_reset_button_pressed() -> void:
	plane_body.visible = true
	Global.load_scene("res://scenes/airplane_hangar.tscn")
