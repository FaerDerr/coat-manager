extends Control
class_name COAT

@export var clear_save_start : bool
@export var clear_installed_mods : bool 

func _ready() -> void:
	if clear_save_start : 
		ProfileManager.manager.clear_save()
	else:
		ProfileManager.manager.startup()
	
	if clear_installed_mods:
		ProfileManager.profile.installed_mods = {}
		ProfileManager.profile.paks = {}
		ProfileManager.manager.save()
	
	$Autosearch.start()
	%TabContainer.current_tab = 0

func _on_save_file_profile_loaded() -> void:
	%CustomPathBody.path_edit_line_edit.text = ProfileManager.profile.installation_folder_path
	
	if ProfileManager.profile.is_modded:
		%SetupModding.setup_button.button_pressed = true
	else:
		%SetupModding.unsetup_button.button_pressed = true

func _on_addon_folder_pressed() -> void:
	var path = ProfileManager.profile.addon_path
	OS.shell_show_in_file_manager(path)

func _on_refresh_mod_list_timeout() -> void:
	var path = ProfileManager.profile.addon_path
	var dir = DirAccess.open(path)
	%ModList.text = str(dir.get_files())
	%ModsStart.text = "Launch with (%s) mods" %dir.get_files().size()


func _on_browse_mods_pressed() -> void: %TabContainer.current_tab = 0
func _on_installed_mods_pressed() -> void: 
	%TabContainer.current_tab = 1
	
func _on_settings_pressed() -> void: %TabContainer.current_tab = 2
func _on_close_pressed() -> void: get_tree().quit()
