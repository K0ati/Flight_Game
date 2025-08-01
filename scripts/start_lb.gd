extends PanelContainer

@export var map_array_init : Array[Map_Class] = []

@onready var lb: Label = %LB
@onready var board: VBoxContainer = %Board

var map_number: int = 0
var db: SQLite
var entries: Array = []

func _ready() -> void: 
	# This inits here b/c first use 0
	Global.map_array = map_array_init

	db = SQLite.new()
	db.path = "user://data.db"
	db.open_db()

	get_leaderboard()

func check_table_exists(table_name: String) -> bool:
	var check_query := "SELECT name FROM sqlite_master WHERE type='table' AND name='%s'" % table_name
	db.query(check_query)
	return db.query_result.size() > 0

func get_leaderboard() -> Array:
	# Naming Convention for maps in SQL, yes arbitrary and bad
	var table_name := "leaderboard_%d" % Global.map_array.find(Global.map_array[map_number])

	if not check_table_exists(table_name):
		print("Table '%s' does not exist." % table_name)
		return []

	var query : String = """
		SELECT * FROM %s
		ORDER BY 
			score DESC,
			CAST(SUBSTR(time, 1, 2) AS INTEGER) * 60 + 
			CAST(SUBSTR(time, 4, 2) AS INTEGER) ASC,
			name ASC""" % [table_name]
	db.query(query)
	update_leaderboard(db)
	return db.query_result

func update_leaderboard(database: SQLite) -> void:
	for child in board.get_children(): # Clear leaderboard display
		child.queue_free()

	for id in range(0, database.query_result.size()):  # Display leaderboard
		var row : Dictionary = database.query_result[id]
		var hbox := HBoxContainer.new()
		var name_label := Label.new()
		var score_label := Label.new()
		var time_label := Label.new()
		var date_label := Label.new()
		
		name_label.text = row["name"]
		score_label.text = str(row["score"])
		time_label.text = row["time"]
		date_label.text = row["date"].substr(row["date"].length() - 5, 5)

		for label: Label in [name_label, score_label, time_label, date_label]:
			label.size_flags_horizontal = Control.SIZE_EXPAND # Format
			hbox.add_child(label)

		name_label.size_flags_stretch_ratio = 2 # Format
		board.add_child(hbox)
	lb.text = "%s Leaderboard" % Global.map_array[map_number].name
	print("Leaderboard %s Shown" % Global.map_array[map_number].name)

func _on_lb_left_pressed() -> void:
	map_number = (map_number - 1) % Global.map_array.size()
	get_leaderboard()
	
func _on_lb_right_pressed() -> void:
	map_number = (map_number + 1) % Global.map_array.size()
	get_leaderboard()
