extends Node
class_name ProfileManager

static var manager : ProfileManager
static var profile : Profile

signal profile_loaded

func _ready() -> void:
	manager = self

func startup():
	if not check_for_existing_profile() : new_profile()
	else: load_profile()

## called first time the app is launched
func new_profile():
	# proceeds with a new Profile
	profile = Profile.new()
	# save
	save()
	load_profile()
	return "NEW GAME CREATED AND LOADED"

func load_profile():
	var file_path = "user://profile.save"
	#assert(not FileAccess.file_exists(file_path), "NO FILE EXISTS")
	
	var temp_save_file = FileAccess.open(file_path, FileAccess.READ)
	var json_string = temp_save_file.get_line()
	var json = JSON.new()
	var parse_result = json.parse(json_string)
	if not parse_result == OK:
		return "ERR : " + json.get_error_message()
	var node_data = json.data # this is a dictionnary
	
	profile = Profile.new()
	profile.load_dict(node_data)
	profile_loaded.emit()

func clear_save():
	profile = Profile.new()
	save()

func save() -> String:
	var file_path = "user://profile.save" ## the user profile path
	var temp_save_file = FileAccess.open(file_path, FileAccess.WRITE)
	var data = profile.save() ## the saving data from the Profile resource
	var json_string = JSON.stringify(data) 
	temp_save_file.store_line(json_string) ## write the profile onto the savefile
	return "Game Saved"

func check_for_existing_profile() -> bool:
	return FileAccess.file_exists("user://profile.save")

## mod entry : 
## modid : {fileid_0 :{pak : -1, last_update : 0000}, fileid_1 :{pak : -2, : last_update: 0000}} 
static func add_mod_entry(modid):
	if profile.installed_mods.has(modid):return
	profile.installed_mods[str(modid)] = {}
	manager.save()

static func add_file_entry(modid, fileid):
	if profile.installed_mods[str(modid)].has(fileid):return
	profile.installed_mods[str(modid)][fileid] = {}
	profile.installed_mods[str(modid)][fileid]["pak"] = -1 ## -1 means not renamed yet
	profile.installed_mods[str(modid)][fileid]["last_update"] = 0 ### impossible server tick

static func remove_mod_entry(modid):
	print("Starting Deletion of mod %s" % modid)
	for fileid in ProfileManager.profile.installed_mods[str(modid)].keys():
		print("... fileid : %s" % fileid)
		var deletepath : String = ProfileManager.profile.addon_path
		deletepath += str(ProfileManager.profile.installed_mods[str(modid)][fileid]["pak"])
		DirAccess.remove_absolute(deletepath)
		
		var pakid : String = str(ProfileManager.profile.installed_mods[str(modid)][fileid]["pak"])
		pakid = pakid.trim_prefix("/pak")
		pakid = pakid.trim_suffix("_dir.vpk")
		pakid = pakid.trim_prefix("0") # does nothing if pakid is 10, but will return 1 if 01
		ProfileManager.profile.installed_mods[str(modid)].erase(fileid)
		print("pak id : %s" % pakid)
		print(ProfileManager.profile.paks.erase(int(pakid)))
		print(ProfileManager.profile.paks.erase(int(pakid)))
		print(ProfileManager.profile.paks)
	check_mod_empty(modid)
	ProfileManager.manager.save()
	print("Done")

static func check_mod_empty(modid):
	print("Checking if mod %s has any file left" % modid)
	if ProfileManager.profile.installed_mods[str(modid)].is_empty():
		ProfileManager.profile.installed_mods.erase(str(modid))
		ProfileManager.manager.save()
		print("None found, deletion")
