extends Control
class_name MainTest

@export var clear_save_start : bool
@export var clear_installed_mods : bool 

func _ready() -> void:
	if clear_save_start : 
		ProfileManager.manager.clear_save()
	else:
		ProfileManager.manager.startup()
	
	if clear_installed_mods:
		ProfileManager.manager.profile.installed_mods = {}
		ProfileManager.manager.save()

func _on_save_file_profile_loaded() -> void:
	%CustomPathBody.path_edit_line_edit.text = ProfileManager.manager.profile.installation_folder_path
	
	if ProfileManager.manager.profile.is_modded:
		%SetupModding.setup_button.button_pressed = true
	else:
		%SetupModding.unsetup_button.button_pressed = true

func _on_addon_folder_pressed() -> void:
	var path = ProfileManager.manager.profile.addon_path
	OS.shell_show_in_file_manager(path)

func _on_refresh_mod_list_timeout() -> void:
	var path = ProfileManager.manager.profile.addon_path
	var dir = DirAccess.open(path)
	%ModList.text = str(dir.get_files())
	$Body/Launch/HBoxContainer2/ModsStart.text = "Launch with (%s) mods" %dir.get_files().size()
