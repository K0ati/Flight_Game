extends Control

@export var fun_facts: Array[String]
var progress : Array
var scene_path : String
var scene_load_status : int = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$FunFact.text = fun_facts[0]
	$LoadingAnimation.play("loading_anim")
	scene_path = Global.scene_path_to_load
	ResourceLoader.load_threaded_request(scene_path)
	
func _process(_delta: float) -> void:
	scene_load_status = ResourceLoader.load_threaded_get_status(scene_path, progress)
	$ProgressBar.value = floor(progress[0]*100)
	if scene_load_status == ResourceLoader.THREAD_LOAD_LOADED:
		var new_scene := ResourceLoader.load_threaded_get(scene_path)
		get_tree().change_scene_to_packed(new_scene)
