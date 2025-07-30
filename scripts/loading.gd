extends Control

@export var fun_facts: Array[String]
@onready var loading: Control = $"."
@onready var fun_fact: Label = $FunFact
@onready var progress_bar: ProgressBar = $ProgressBar
@onready var loading_animation: AnimationPlayer = $LoadingAnimation

var progress : Array
var scene_path : String
var scene_load_status : int = 0

func _ready() -> void:
	fun_fact.text = fun_facts.pick_random()
	loading_animation.play("loading_anim")
	scene_path = Global.scene_path_to_load
	ResourceLoader.load_threaded_request(scene_path)

func _process(_delta: float) -> void:
	scene_load_status = ResourceLoader.load_threaded_get_status(scene_path, progress)
	progress_bar.value = floor(progress[0]*100)
	if scene_load_status == ResourceLoader.THREAD_LOAD_LOADED:
		var new_scene := ResourceLoader.load_threaded_get(scene_path)
		TransitionScreen.transition()
		await TransitionScreen.on_transition_finished
		get_tree().change_scene_to_packed(new_scene)
