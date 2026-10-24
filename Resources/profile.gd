extends Resource
class_name Profile

@export var installation_folder_path : String = ""

func _init(_inst_folder_path : String = "") -> void:
	installation_folder_path = _inst_folder_path

func save() -> Dictionary:
	var save_dict = {
	"installation_folder_path" : installation_folder_path
	}
	return save_dict

func load_dict(dict : Dictionary) -> Profile:
	installation_folder_path = dict["installation_folder_path"]
	return self
