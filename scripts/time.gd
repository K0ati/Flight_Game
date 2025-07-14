extends Label

var time: float = 0.0
var minutes: int = 0
var seconds: int = 0

func _process(delta):
	time += delta
	seconds = int(fmod(time, 60))
	minutes = int(fmod(time, 3600) / 60)
	$HUD/Timer/Min.text = "%02d:" % minutes
	$HUD/Timer/Sec.text = "%02d" % seconds
