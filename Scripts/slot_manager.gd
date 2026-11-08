extends Node
class_name SlotManager

static var instance : SlotManager

static var addon_path : String # helper
static var to_be_installed_ids : Array[int] = []

func _ready() -> void:
	instance = self


static func install_mods(modid : int, names : String):
	# check for existing, recorded mods in the profile save
	for id in ProfileManager.profile.installed_mods.keys():
		if not ProfileManager.profile.installed_mods[modid]["installed"]:
			print(modid)
			pass ## install the mod



static func create_new_name(id) -> String:
	var new_name = addon_path+"/pak%02d_dir.vpk" % id
	print(addon_path+"/pak"+str(id)+"_dir.vpk")
	return new_name

func _on_validate_mods_pressed() -> void:
	pass
