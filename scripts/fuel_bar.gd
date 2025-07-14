extends ProgressBar

@onready var timer = $Timer
@onready var loss_bar = $LossBar

var fuel = 0 : set = _set_fuel

func _set_fuel(new_fuel):
	var prev_fuel = fuel
	fuel = min(max_value, new_fuel)
	value = fuel
	if fuel <= 0:
		pass
	if fuel < prev_fuel:
		timer.start()
	else:
		loss_bar.value = fuel
	

func init_fuel(_fuel):
	fuel = _fuel
	max_value = fuel
	value = fuel
	loss_bar.max_value = fuel
	loss_bar.value = fuel


func _on_timer_timeout() -> void:
	loss_bar.value = fuel
