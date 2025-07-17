extends ProgressBar

#@onready var health_node: Health = get_parent().get_node("Health")
#@onready var divider_container: Control = $DividerContainer
##@onready var bar: ProgressBar = get_node("HealthBar")
#
#func _ready():
	## Connect to health signals
	#health_node.health_changed.connect(_on_health_changed)
	#health_node.max_health_changed.connect(_on_max_health_changed)
#
	## Initialize bar
	#max_value = health_node.max_health
	#value = health_node.health
	#
	#draw_dividers()
#
#func _on_health_changed(diff: int) -> void:
	##value = health_node.health  # Update the bar
	#var target = health_node.health
	#var tween = create_tween()
	#tween.tween_property(self, "value", target, 0.3).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
#
#
#func _on_max_health_changed(diff: int) -> void:
	#max_value = health_node.max_health
	#value = health_node.health  # Just in case current health also changed
	#draw_dividers()
#
#func draw_dividers():
	#clear_dividers()  # Clear old dividers
#
	#var max_health = health_node.max_health
	#if max_health == 1:
		#return
#
	#var unit_width = size.x / max_health
#
	#for i in range(1, max_health):
		#var line = ColorRect.new()
		#line.color = Color(0, 0, 0, 1)
		#line.size = Vector2(2, $DividerContainer.size.y)
		#line.position = Vector2(i * unit_width - 1, 0)  # Align nicely
		#divider_container.add_child(line)
#
#func clear_dividers():
	#for child in divider_container.get_children():
		#child.queue_free()

# Testing
#func _process(delta):
	#if Input.is_action_just_pressed("ui_down"):
		#health_node.health -= 1
	#if Input.is_action_just_pressed("ui_up"):
		#health_node.health += 1
