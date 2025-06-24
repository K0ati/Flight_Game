extends TextureProgressBar

@onready var health_node: Health = get_parent().get_node("Health")

func _ready():
	# Connect to health signals
	health_node.health_changed.connect(_on_health_changed)
	health_node.max_health_changed.connect(_on_max_health_changed)

	# Initialize bar
	max_value = health_node.max_health
	value = health_node.health


func _on_health_changed(diff: int) -> void:
	value = health_node.health  # Update the bar


func _on_max_health_changed(diff: int) -> void:
	max_value = health_node.max_health
	value = health_node.health  # Just in case current health also changed
