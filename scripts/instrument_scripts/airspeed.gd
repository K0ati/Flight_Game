extends CenterContainer

@onready var indicator := $Control/Indicator
@onready var label: Label = $Face/Label

func update_speed(speed: float, min_speed: float, max_speed: float) -> void:
	var s := remap(speed, min_speed, max_speed, 35, 360)
	if speed < min_speed:
		s = 35
	indicator.rotation = deg_to_rad(s)
	# Sort of scales to the plane speed_boost
	label.text = str(int(speed * (max_speed - 40) / 5))
