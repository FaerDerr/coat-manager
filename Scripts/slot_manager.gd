extends Node
class_name SlotManager

static var instance : SlotManager
static var addon_path : String # helper


func _ready() -> void:
	instance = self

static func install_mods(modid, fileid):
	var path = ProfileManager.profile.addon_path +"/temp/"
	var oldname = ProfileManager.profile.installed_mods[str(modid)][fileid]["pak"]
	for slotnb in range(1,100):
		if not ProfileManager.profile["paks"].has(slotnb):
			var newname = create_new_name(slotnb)
			DirAccess.rename_absolute(path+oldname,ProfileManager.profile.addon_path+"/"+newname)
			ProfileManager.profile.installed_mods[str(modid)][fileid]["pak"] = newname
			ProfileManager.profile.paks.get_or_add(slotnb)
			ProfileManager.manager.save()
			print("Mod was saved under the %s slot" % slotnb)
			return
	
	push_error("NO MORE SLOT ALLOWED")

static func create_new_name(id) -> String:
	var new_name = addon_path+"/pak%02d_dir.vpk" % id
	print(addon_path+"/pak"+str(id)+"_dir.vpk")
	return new_name

func _on_validate_mods_pressed() -> void:
	pass
