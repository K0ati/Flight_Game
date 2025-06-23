extends ProgressBar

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
	var target = health_node.health
	var tween = create_tween()
	tween.tween_property(self, "value", target, 0.3).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)


func _on_max_health_changed(diff: int) -> void:
	max_value = health_node.max_health
	value = health_node.health  # Just in case current health also changed

# Testing
func _process(delta):
	if Input.is_action_just_pressed("ui_down"):
		health_node.health -= 1
	if Input.is_action_just_pressed("ui_up"):
		health_node.health += 1
