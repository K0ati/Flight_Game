extends CenterContainer

@onready var indicator := $Control/Indicator

func update_speed(speed: float, min_speed: float, max_speed: float) -> void:
	var s := remap(speed, min_speed, max_speed, 35, 360)
	if speed < min_speed:
		s = 30
	indicator.rotation = deg_to_rad(s)
