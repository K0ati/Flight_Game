extends PanelContainer

@export var timer : CanvasLayer
@export var keyboard : PanelContainer

@onready var map_number : int = Global.map_array.find(Global.map_array[Global.map_i])
@onready var player_name: TextEdit = %Name
@onready var board: VBoxContainer = %Board

var date : String = Time.get_date_string_from_system()
var db : SQLite
var score_entered : bool = false
var inputting : bool = false

const PLAYERS_TO_DISPLAY : int = 5

func _ready() -> void: # Make table
	db = SQLite.new()
	db.path = "user://data.db"
	db.open_db()
	var table := {
		"id" : {"data_type" : "int", "primary_key" : true,
"not_null" : true, "auto_increment" : true},
		"name" : {"data_type" : "text"},
		"score" : {"data_type" : "int"},
		"time" : {"data_type" : "String"},
		"date" : {"data_type" : "String"},
	}
	var table_name := "leaderboard_%d" % map_number
	db.create_table(table_name, table)

func _process(_delta: float) -> void: # Type
	if player_name.has_focus():
		inputting = true
		keyboard.visible = true
	player_name.text = keyboard.output_string

func _on_enter_pressed() -> void:
	if keyboard.output_string.length() == 0:
		print("Name Too Short")
		return

	keyboard.visible = false

	if score_entered: # Prevent double entries
		print("Score Already Entered")
		return

	score_entered = true

	var data := {
		"name" : player_name.text,
		"score" : int(Global.points),
		"time" : timer.final_time,
		"date" : date
	}

	var table_name := "leaderboard_%d" % map_number
	db.query("BEGIN")
	db.insert_row(table_name, data)
	db.query("COMMIT")
	get_top()
	
	print("New Score Inserted in Map ", map_number, data)

func get_top() -> Array:
	var table_name := "leaderboard_%d" % map_number
	var query : String = """
		SELECT * FROM %s
		ORDER BY 
			score DESC,
			CAST(SUBSTR(time, 1, 2) AS INTEGER) * 60 + 
			CAST(SUBSTR(time, 4, 2) AS INTEGER) ASC,
			name ASC
		LIMIT %d""" % [table_name, PLAYERS_TO_DISPLAY]
	db.query(query)
	update_leaderboard(db)
	
	print("Leaderboard %d Updated" % map_number)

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
