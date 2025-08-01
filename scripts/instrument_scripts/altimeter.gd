extends CenterContainer

@onready var hand_large := $Control/HandLarge
@onready var hand_small := $Control/HandSmall
@onready var label: Label = $Face/Label

func update_altitude(value: float) -> void:
	var height := value * 3
	var h := fmod(height, 100) / 100
	var t := height / 1000.0
	hand_large.rotation = deg_to_rad(360 * h)
	hand_small.rotation = deg_to_rad(360 * t)
	label.text = str(int(height))
