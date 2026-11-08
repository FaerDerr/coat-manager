extends Node
class_name FileManager

static var file_manager : FileManager
static var Decompressor : Node
@export var uncompressor : Node


func _ready() -> void:
	file_manager = self
	Decompressor = uncompressor

# ------------------------------------------------------------------------------ CUSTOM METHODS

## will now start the unzipping
func download_done(modid):
	var path = ProfileManager.profile.addon_path
	var dir = DirAccess.open(path)
	ProfileManager.add_mod_entry(modid)
	for file in dir.get_files():
		if file.begins_with("temp"):
			var local_path = path+"/"+file.get_basename()
			uncompress(local_path, ProfileManager.profile.addon_path,modid)


# file path (with name), dir path (no name)
static func uncompress(filepath:String, dirpath:String,modid:int):
	var names = Decompressor.UnpackArchive(filepath,dirpath)
	print(names)
	print("Done, deleting old compressed file")
	DirAccess.remove_absolute(filepath)
	print("Done removing")
	#SlotManager.install_mods(names)

# ------------------------------------------------------------------------------ OBSOLETE & DEGUB

func _on_uncompress_pressed() -> void:
	pass
	#download_done()
