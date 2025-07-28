extends PanelContainer

@onready var grid_container: GridContainer = %GridContainer

var collectable: Collectable_Class = null
var display_on: bool = false
var collectable_focused: bool = false

func _ready() -> void:
	display_on = false

func _process(_delta: float) -> void:
	if not display_on:
		return
	
	for display_container: PanelContainer in grid_container.get_children():
		if display_container.get_child(0).has_focus():
			if not collectable_focused:
				print("New Display Focused")
			collectable_focused = true
			collectable = Global.collectable_array[display_container.get_index()]
			return

	if collectable_focused:
		print("No Displays Focused")
		collectable_focused = false

func show_display() -> void:
	display_on = true
	if Global.collectable_array.size() == 0:
		return
	grid_container.columns = int((Global.collectable_array.size() - 1) ** (0.5)) + 1
	
	for child in grid_container.get_children():
		child.queue_free()

	for i in range(0, Global.collectable_array.size()):
		var panel := PanelContainer.new()
		var image := TextureRect.new()

		panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
		grid_container.add_child(panel)

		image.texture = Global.collectable_array[i].display_image
		image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		image.focus_mode = Control.FOCUS_CLICK	
		image.custom_minimum_size.y = int(size.y / ceil(Global.collectable_array.size()) / grid_container.columns)
		panel.add_child(image)
