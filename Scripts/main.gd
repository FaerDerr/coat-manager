extends Control

func _on_save_file_profile_loaded() -> void:
	%CustomPathBody.path_edit_line_edit.text = ProfileManager.manager.profile.installation_folder_path
