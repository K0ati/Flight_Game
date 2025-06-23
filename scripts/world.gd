extends Node3D

@onready var plane = $plane
@onready var damage = $DamageArea

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Global.coins = 0 # Replace with function body.
	damage.connect("damage_area_entered", self._on_damage_area_entered)

func _on_damage_area_entered():
	$plane/HealthUI/HealthContainer/Health.set_health($plane/HealthUI/HealthContainer/Health.get_health() - 1)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
