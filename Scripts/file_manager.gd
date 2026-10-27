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
	var path = ProfileManager.manager.profile.addon_path
	var dir = DirAccess.open(path)
	ProfileManager.add_mod_entry(modid)
	for file in dir.get_files():
		if file.begins_with("temp"):
			var local_path = path+"/"+file.get_basename()
			uncompress(local_path, ProfileManager.manager.profile.addon_path,modid)


# file path (with name), dir path (no name)
static func uncompress(filepath:String, dirpath:String,modid:int):
	var names = Decompressor.UnpackArchive(filepath,dirpath)
	print("Done, deleting old compressed file")
	DirAccess.remove_absolute(filepath)
	print("Done removing")
	ProfileManager.register_old_names(modid,names)
	SlotManager.install_mods()

func check_and_rename_mods():
	print("Start allocating new slots to unamed & unregistered mods")
	pass

# ------------------------------------------------------------------------------ OBSOLETE & DEGUB

## #OBSOLETE
static func OBSOLETE_unzip(path_to_zip : String) -> void:
	var zr : ZIPReader = ZIPReader.new()
	print("Start uncompressing at path : ", path_to_zip)
	var error = zr.open(path_to_zip)
	if error != OK :
		push_error(error)
	else:
		print("Files : ", zr.get_files())
		for filepath in zr.get_files():
			var trimmed_path : String = path_to_zip.trim_suffix(".zip")
			print("trimmed path : ", trimmed_path)
			print(trimmed_path + filepath)
			var fa = FileAccess.open(
				ProfileManager.manager.profile.addon_path+"/"+filepath, 
				FileAccess.WRITE)
			#push_error(FileAccess.get_open_error())
			fa.store_buffer(zr.read_file(filepath))
			
			print(path_to_zip+".zip")
			DirAccess.remove_absolute(path_to_zip)

func _on_uncompress_pressed() -> void:
	pass
	#download_done()
