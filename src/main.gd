extends Node

var ui : Control

func _ready() -> void:
	ui = Control.new()
	add_child(ui)

func _process(delta: float) -> void:
	pass
