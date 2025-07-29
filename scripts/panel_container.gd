extends PanelContainer

@onready var lb: Label = $VBoxContainer/HBoxContainer/LB
@onready var board: VBoxContainer = $VBoxContainer/Board

var map_number: int = 0
var db: SQLite
var entries: Array = []

const MAP_ARRAY_SIZE = 2 # Yes, this is dumb

func _ready() -> void:
	db = SQLite.new()
	db.path = "user://data.db"
	db.open_db()

	var table_name := "leaderboard_%d" % map_number
	lb.text = table_name
	
	if not check_table_exists(table_name):
		print("Table '%s' does not exist." % table_name)
		return

	var query := """
		SELECT * FROM %s
		ORDER BY 
			score DESC,
			CAST(SUBSTR(time, 1, 2) AS INTEGER) * 60 + 
			CAST(SUBSTR(time, 4, 2) AS INTEGER) ASC,
			name ASC
	""" % table_name

	db.query(query)

	if db.query_result:
		entries = db.query_result
		print("Fetched %d entries from %s" % [entries.size(), table_name])
	else:
		print("No entries found or query failed for %s" % table_name)


func check_table_exists(table_name: String) -> bool:
	var check_query := "SELECT name FROM sqlite_master WHERE type='table' AND name='%s'" % table_name
	db.query(check_query)
	return db.query_result.size() > 0

func update_leaderboard(database: SQLite) -> void:
	for child in board.get_children(): # Clear leaderboard display
		child.queue_free()

	for id in range(0, database.query_result.size()):  # Display leaderboard
		var row : Dictionary = database.query_result[id]
		var hbox := HBoxContainer.new()
		var name_label := Label.new()
		var score_label := Label.new()
		var time_label := Label.new()

		name_label.text = row["name"]
		score_label.text = str(row["score"])
		time_label.text = row["time"]

		for label: Label in [name_label, score_label, time_label]:
			label.size_flags_horizontal = Control.SIZE_EXPAND # Format
			hbox.add_child(label)

		name_label.size_flags_stretch_ratio = 2.5 # Format

		board.add_child(hbox)

func _on_lb_left_pressed() -> void:
	map_number = (map_number - 1) % MAP_ARRAY_SIZE

func _on_lb_right_pressed() -> void:
	map_number = (map_number + 1) % MAP_ARRAY_SIZE
