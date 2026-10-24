extends Node
class_name ProfileManager

static var manager : ProfileManager
var profile : Profile

var installation_folder_path : String = ""

func _ready() -> void:
	manager = self

#static func new_profile():
	## proceeds with a new Profile
	#save_file = Profile.new()
	## save
	#save()
	#load_save(slot_available)
	#return "NEW GAME CREATED AND LOADED"
