extends PanelContainer

@onready var row_1: HBoxContainer = $MarginContainer/Rows/Row1
@onready var row_2: HBoxContainer = $MarginContainer/Rows/Row2
@onready var row_3: HBoxContainer = $MarginContainer/Rows/Row3
@onready var shift: Button = $MarginContainer/Rows/Row3/Shift
@onready var back: Button = $MarginContainer/Rows/Row2/Back

var output_string: String
var shift_on: bool = true
var button_pressed: bool = false
var button_array: Array
const MAX_STRING_LENGTH = 18

func _ready() -> void:
	button_array.append_array(row_1.get_children())
	button_array.append_array(row_2.get_children())
	button_array.append_array(row_3.get_children())
	for child: Button in button_array:
		child.pressed.connect(_on_key_pressed.bind(child))

func _on_key_pressed(button: Button) -> void:
	if button == shift:
		shift_on = not shift_on
		print("Shift Enabled")
	elif button == back:
		if output_string.length() > 0:
			output_string = output_string.substr(0, output_string.length() - 1)
		print("Keyboard Backspace")
	else:
		var next_letter: String = button.text.to_upper() if shift_on else button.text.to_lower()
		shift_on = false
		if output_string.length() <= MAX_STRING_LENGTH:
			output_string += next_letter
			print("next_letteracter Typed")
		else:
			print("String Too Long")
	for key: Button in button_array: # This doesn't really matter for current font but in case of change
		key.text = key.name.to_upper() if shift_on else key.name.to_lower()
	print(output_string)
