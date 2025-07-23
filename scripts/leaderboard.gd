extends Control

@export var timer : CanvasLayer
@export var keyboard : Panel
@onready var player_name : TextEdit = $MarginContainer/VBoxContainer/HBoxContainer/Name
@onready var board : VBoxContainer = $MarginContainer/VBoxContainer/Board
@onready var input_name: TextEdit = $MarginContainer/VBoxContainer/HBoxContainer/Name

var date : String = Time.get_date_string_from_system()
var db : SQLite
var score_entered : bool = false
var players_displayed : int = 5
var inputting : bool = false

func _ready() -> void: # Make table
	db = SQLite.new()
	db.path = "user://data.db"
	db.open_db()
	var table := {
		"id" : {"data_type" : "int", "primary_key" : true,
"not_null" : true, "auto_increment" : true},
		"name" : {"data_type" : "text"},
		"score" : {"data_type" : "int"},
		"time" : {"data_type" : "String"}, # Flight time
		"date" : {"data_type" : "String"},
	}
	db.create_table("leaderboard", table)

func _process(_delta: float) -> void: # Type
	if input_name.has_focus():
		inputting = true
		keyboard.visible = true
	input_name.text = keyboard.output_string

func _on_enter_pressed() -> void:
	keyboard.visible = false

	if score_entered: # Prevent double entries
		print("Score Already Entered")
		return

	score_entered = true

	var data := {
		"name" : player_name.text,
		"score" : int(Global.coins),
		"time" : timer.final_time,
		"date" : date
	}

	db.query("BEGIN")
	db.insert_row("leaderboard", data)
	db.query("COMMIT")
	get_top()
	
	print("New Score Inserted: ", data)

func get_top() -> Array:
	var query : String = """
		SELECT * FROM leaderboard
		ORDER BY 
			score DESC,
			CAST(SUBSTR(time, 1, 2) AS INTEGER) * 60 + 
			CAST(SUBSTR(time, 4, 2) AS INTEGER) ASC,
			name ASC
		LIMIT """ + str(players_displayed)
	db.query(query)
	update_leaderboard(db)
	
	print("Leaderboard Updated")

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

		name_label.text = row["name"]
		score_label.text = str(row["score"])
		time_label.text = row["time"]

		for label: Label in [name_label, score_label, time_label]:
			label.size_flags_horizontal = Control.SIZE_EXPAND # Format
			hbox.add_child(label)

		name_label.size_flags_stretch_ratio = 2.5 # Format

		board.add_child(hbox)
