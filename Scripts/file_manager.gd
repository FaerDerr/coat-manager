extends Node
class_name FileManager

static var file_manager : FileManager
static var Decompressor : Node
@export var uncompressor : Node
var file_found_online_scene = "res://Scenes/UIComponents/files_found.tscn"
var modcountnumber

func _ready() -> void:
	file_manager = self
	Decompressor = uncompressor

# ------------------------------------------------------------------------------ CUSTOM METHODS

## will now start the unzipping
func download_done(modid):
	ProfileManager.manager.save()
	var path = ProfileManager.profile.addon_path + "/temp"
	var dir = DirAccess.open(path)
	print(path)
	if dir == null : return
	#ProfileManager.add_mod_entry(modid)
	for file in dir.get_files():
		var fileid = file.get_basename()
		var local_path = path+"/"+fileid
		#print("uncompressing fileid %s of mod %s" % [fileid,modid])
		uncompress(local_path,path,modid,fileid)


# file path (with name), dir path (no name)
static func uncompress(filepath:String, dirpath:String,modid,fileid):
	var names = Decompressor.UnpackArchive(filepath,dirpath)
	print(names)
	if names.size() > 1:
		pass
	for n in names:
		if n.to_lower().contains("readme"):
			#print(filepath+"/"+n)
			DirAccess.remove_absolute(ProfileManager.profile.addon_path+"/temp/"+n) # that should remove readmes
		else:
			ProfileManager.profile.installed_mods[str(modid)][fileid]["pak"] = n
			ProfileManager.manager.save()
	
	print("Done, deleting old compressed file")
	DirAccess.remove_absolute(filepath)
	print("Done removing")
	SlotManager.install_mods(modid,fileid)


# ------------------------------------------------------------------------------ OBSOLETE & DEGUB
