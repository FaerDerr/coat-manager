extends HBoxContainer
## this class is used to setup / check if the Deadlock installation is mod-compatible
## it can be used on its own, or used with the setup_modding_scene for debug purposes
class_name ModSetupper

@export var setup_button : Button
@export var unsetup_button : Button

func grab_game_info() -> String:
	var inst_folder : String = ProfileManager.manager.profile.installation_folder_path
	var game_info_path : String = inst_folder+"/game/citadel/gameinfo.gi"
	assert(FileAccess.file_exists(game_info_path), "NO GAME INFO FOUND, CHECK FOLDER")
	return game_info_path

func unsetup_modding(path):
	var sane_file = FileAccess.open("res://Files/sane_gameinfo.gi", FileAccess.READ)
	var temp_save_file = FileAccess.open(path, FileAccess.WRITE)
	temp_save_file.store_string(sane_file.get_as_text())

func setup_modding(path):
	var mod_file = FileAccess.open("res://Files/moded_gameinfo.gi", FileAccess.READ)
	var temp_save_file = FileAccess.open(path, FileAccess.WRITE)
	temp_save_file.store_string(mod_file.get_as_text())

func _on_setup_pressed() -> void:
	setup_modding(grab_game_info())

func _on_un_setup_pressed() -> void:
	unsetup_modding(grab_game_info())
