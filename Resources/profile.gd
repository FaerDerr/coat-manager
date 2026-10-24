extends Resource
class_name Profile

@export var installation_folder_path : String = "" ## Properties -> Installed FIles -> Browse
@export var addon_path : String = "" ## addon path for mod depot
@export var is_modded : bool = false ## is the profile playing on moded or not

func _init(
	_inst_folder_path : String = "",
	_is_mod : bool = false,
	_addon_path : String = ""
	) -> void:
		
	installation_folder_path = _inst_folder_path
	is_modded = _is_mod
	addon_path = _addon_path
	

func save() -> Dictionary:
	var save_dict = {
	"installation_folder_path" : installation_folder_path,
	"is_modded" : is_modded,
	"addon_path" : addon_path
	}
	return save_dict

func load_dict(dict : Dictionary) -> Profile:
	installation_folder_path = dict["installation_folder_path"]
	is_modded = dict["is_modded"]
	addon_path = dict["addon_path"]
	return self
