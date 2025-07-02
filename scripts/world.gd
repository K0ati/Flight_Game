extends Node3D

@onready var health_node: Health = $plane/HealthUI/HealthContainer/Health

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.coins = 0 # Replace with function body.
	$Environment.add_child(Global.selected_map.scene.instantiate())

	#var connected = damage.connect("damage_area_entered", self._on_damage_area_entered)
	#print("Connected: ", connected)

func _on_damage_area_entered():
	health_node.health -= 1

func _on_reset_button_pressed() -> void:
	print("presesd")
	get_tree().change_scene_to_file("res://scenes/airplane_hangar.tscn")
