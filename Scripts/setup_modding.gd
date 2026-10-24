extends HBoxContainer
## this class is used to setup / check if the Deadlock installation is mod-compatible
## it can be used on its own, or used with the setup_modding_scene for debug purposes
class_name ModSetupper

#static func setup_check():
	##assert(ProfileManager.manager.installation_folder_path != "", "NO FOLDER SET")
#
### debug option
func _on_button_pressed() -> void:
	grab_game_info()

func grab_game_info():
	var inst_folder : String = ProfileManager.manager.profile.installation_folder_path
	var game_info_path : String = inst_folder+"/game/citadel/gameinfo.gi"
	print(game_info_path)
	print(FileAccess.file_exists(game_info_path))
	
	var temp_file = FileAccess.open(game_info_path, FileAccess.READ)
	var text = temp_file.get_as_text()
	
	print(text)
	print("DONE")
