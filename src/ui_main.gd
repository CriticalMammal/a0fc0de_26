extends Control

# instanced Nodes
var file_dialogue : FileDialog

# existing Nodes
var btn_file_picker : Button

# data vars
var data_fp : String = ""



func _ready() -> void:
	file_dialogue = FileDialog.new()
	add_child(file_dialogue)
	file_dialogue.file_mode = FileDialog.FILE_MODE_OPEN_FILE
	file_dialogue.access = FileDialog.ACCESS_FILESYSTEM
	btn_file_picker = find_btn("btn_file_picker")
	
	# connect signals (events) to their listeners
	if (btn_file_picker):
		btn_file_picker.pressed.connect(_on_btn_picker_pressed)
	file_dialogue.file_selected.connect(_on_fdialogue_selected)



# signal callback (event listeners)
# used when the button is pressed for file picking
func _on_btn_picker_pressed() -> void:
	file_dialogue.popup_centered_clamped()



# signal callback (event listeners)
func _on_fdialogue_selected(str_in : String) -> void:
	data_fp = str_in
	print_debug("fp = " + data_fp)
	if (check_path_ext(data_fp, ".txt")):
		print_debug("successfully selected a .txt file")
	else:
		print_debug("not a txt file")



# a helper function to find a named button
func find_btn(node_name: String) -> Button:
	var btn_search = find_child(node_name, true, false)
	if (btn_search):
		var btn_type_convert : Button = btn_search as Button
		if (btn_type_convert):
			return btn_type_convert
		else:
			return null
	else:
		return null



# a helper function to check the file extension of a str path
func check_path_ext(str_path:String, str_ext:String) -> bool:
	if (str_path.ends_with(str_ext)):
		return true
	else:
		return false
