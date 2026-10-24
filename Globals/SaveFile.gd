extends Node
class_name SaveFile

static var save : SaveFile

var installation_folder_path : String = ""

func _ready() -> void:
	save = self
