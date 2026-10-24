extends HBoxContainer
## this class is used to setup / check if the Deadlock installation is mod-compatible
## it can be used on its own, or used with the setup_modding_scene for debug purposes
class_name ModSetupper

#static func setup_check():
	##assert(ProfileManager.manager.installation_folder_path != "", "NO FOLDER SET")
#
### debug option
#func _on_button_pressed() -> void:
	#setup_check()
