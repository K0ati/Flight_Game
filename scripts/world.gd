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
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
