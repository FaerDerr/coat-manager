extends Resource
class_name Profile

@export var installation_folder_path : String = "" ## Properties -> Installed FIles -> Browse
@export var addon_path : String = "" ## addon path for mod depot
@export var is_modded : bool = false ## is the profile playing on moded or not
@export var installed_mods : Dictionary ## "modid" : installed_paks = [id,id,id]
@export var paks : Dictionary ## {0 : modid, 1 : modid, ...}  

func _init(
	_inst_folder_path : String = "",
	_is_mod : bool = false,
	_addon_path : String = "",
	_installed_mods : Dictionary = {},
	_paks : Dictionary = {}
	) -> void:
		
	installation_folder_path = _inst_folder_path
	is_modded = _is_mod
	addon_path = _addon_path
	installed_mods = _installed_mods
	paks = _paks

func save() -> Dictionary:
	var save_dict = {
	"installation_folder_path" : installation_folder_path,
	"is_modded" : is_modded,
	"addon_path" : addon_path,
	"installed_mods" : installed_mods,
	"paks" : paks
	}
	return save_dict

func load_dict(dict : Dictionary) -> Profile:
	installation_folder_path = dict["installation_folder_path"]
	is_modded = dict["is_modded"]
	addon_path = dict["addon_path"]
	installed_mods = dict["installed_mods"]
	paks = dict["paks"]
	return self
