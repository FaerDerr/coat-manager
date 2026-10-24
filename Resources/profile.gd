extends Resource
class_name Profile

@export var installation_folder_path : String = ""
@export var is_modded : bool = false

func _init(
	_inst_folder_path : String = "",
	_is_mod : bool = false
	) -> void:
		
	installation_folder_path = _inst_folder_path
	is_modded = _is_mod

func save() -> Dictionary:
	var save_dict = {
	"installation_folder_path" : installation_folder_path,
	"is_modded" : is_modded
	}
	return save_dict

func load_dict(dict : Dictionary) -> Profile:
	installation_folder_path = dict["installation_folder_path"]
	is_modded = dict["is_modded"]
	return self
