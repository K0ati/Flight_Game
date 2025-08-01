extends Sprite2D

@export var maxLength: int = 50
@onready var parent := $".."

var pressing: bool = false
var deadzone: int = 15
const LERP_SPEED = 10

func _ready() -> void:
	deadzone = parent.deadzone
	maxLength *= parent.scale.x

func _process(delta: float) -> void:
	if pressing:
		if get_global_mouse_position().distance_to(parent.global_position) <= maxLength:
			global_position = lerp(global_position, get_global_mouse_position(), delta * LERP_SPEED)
		else:
			var angle : float = parent.global_position.angle_to_point(get_global_mouse_position())
			global_position.x = lerp(global_position.x, parent.global_position.x + cos(angle)*maxLength, delta * LERP_SPEED)
			global_position.y = lerp(global_position.y, parent.global_position.y + sin(angle)*maxLength, delta * LERP_SPEED)
		calculateVector()
	else:
		global_position = lerp(global_position, parent.global_position, delta * LERP_SPEED / 2)
		parent.posVector = Vector2(0,0)
		
func calculateVector() -> void:
	if abs((global_position.x - parent.global_position.x)) >= deadzone:
		parent.posVector.x = (global_position.x - parent.global_position.x)/maxLength
	if abs((global_position.y - parent.global_position.y)) >= deadzone:
		parent.posVector.y = (global_position.y - parent.global_position.y)/maxLength

func _on_button_button_down() -> void:
	pressing = true

func _on_button_button_up() -> void:
	pressing = false
