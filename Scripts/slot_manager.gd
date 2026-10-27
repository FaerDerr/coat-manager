extends Node
class_name SlotManager

static var instance : SlotManager

static var addon_path : String # helper
static var known_pak_ids : Array[int] = []
static var to_be_installed_ids : Array[int] = []

func _ready() -> void:
	instance = self
	
## all mods should have a name like : pak00_dir.vpk
static func set_mod_ids() -> bool:
	print("Start validating files")
	addon_path = ProfileManager.manager.profile.addon_path
	
	for id in to_be_installed_ids: # for each uninstalled id
		print(">>> Installing %s" % id)
		for old_name in ProfileManager.manager.profile.installed_mods[id]["old_names"]: # and for each extracted file
			print("> Validating new id for %s" % old_name)
			var new_id: int = validate_file(old_name) # grab a new, valid id
			if new_id == -1: return false # 99+ mods installed.
			ProfileManager.manager.profile.installed_mods[id]["paks"].append(new_id)
			var new_name = create_new_name(new_id)
			DirAccess.rename_absolute(addon_path+"/"+str(old_name), addon_path+"/"+str(new_name)) # and set it
		ProfileManager.manager.profile.installed_mods[id]["installed"] = true
	
	ProfileManager.manager.save()
	return true

static func install_mods():
	print("Detect downloaded, uncompressed but not validated files...")
	var instal_list = ProfileManager.manager.profile.installed_mods
	# for each modid in the installed list mod
	for modid in instal_list:
		if instal_list[modid]["installed"] == false:
			to_be_installed_ids.append(modid) # mark mods that needs to be installed
		else:
			for pak in instal_list[modid]["paks"]:
				known_pak_ids.append(pak) # store the ids of those who already are
	
	# now begin the instal process
	set_mod_ids()
	print("...Done")

## validate file by returning the new id
static func validate_file(filename : String) -> int:
	if not filename.begins_with("pak") or not filename.ends_with("_dir.vpk"):
		print("Misnamed file found : %s" % filename)
		return grab_new_id()
	
	var trimmed_id = filename.trim_prefix("pak")
	trimmed_id = filename.trim_suffix("_dir.vpk")
	
	if instance.known_pak_ids.has(int(trimmed_id)):
		print("pak with that number is already known : %s" % trimmed_id)
		return grab_new_id()
	
	return int(trimmed_id) ## 99+ mods.


## iterate trough ids (0->100). each step, checks is it is already registered or free.
## if free, return the new id
static func grab_new_id() -> int:
	for id in range(0,100):
		if not instance.known_pak_ids.has(id):
			instance.known_pak_ids.append(id) # remember the id
			return id
	return -1

static func create_new_name(id) -> String:
	var new_name = addon_path+"/pak%02d_dir.vpk" % id
	print(addon_path+"/pak"+str(id)+"_dir.vpk")
	return new_name

func _on_validate_mods_pressed() -> void:
	set_mod_ids()
