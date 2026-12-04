extends Node

var ui : Control
var uid_main_ui : String = "uid://0feiyrc8xofi"

func _ready() -> void:
	ui = load(uid_main_ui).instantiate()
	add_child(ui)

func _process(delta: float) -> void:
	pass
