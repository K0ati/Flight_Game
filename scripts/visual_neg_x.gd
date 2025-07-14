extends MeshInstance3D

var player : Node3D = null
@export var show_distance := 100.0
var visible_now := false
var color = mesh.material.albedo_color
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#hide()
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if not player:
		# Try to find the player once it's spawned
		var players = get_tree().get_nodes_in_group("player")
		if players.size() > 0:
			player = players[0]
			print("Player found:", player.name)
		return  # wait until player is found

	# Show/hide based on distance
	var my_x = global_transform.origin.x
	var player_x = player.global_transform.origin.x
	var dist = abs(my_x - player_x)
	
	if dist > 100.0:
		color.a = 0.0
		mesh.material.albedo_color = color
	else: 
		color.a = 0.4 - (dist - 0) / 250
		mesh.material.albedo_color = color
