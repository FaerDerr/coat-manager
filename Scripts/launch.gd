extends Control

var applicationpath = ""
var setup = "res://Scripts/setup_modding.gd"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func grab_game_info() -> String:
	var inst_folder : String = ProfileManager.manager.profile.installation_folder_path
	var game_info_path : String = inst_folder+"/game/citadel/gameinfo.gi"
	assert(FileAccess.file_exists(game_info_path), "NO GAME INFO FOUND, CHECK FOLDER")
	return game_info_path


func _on_play_with_mods_pressed():
	if applicationpath == "":
		applicationpath = ProfileManager.manager.profile.installation_folder_path + "/game/bin/win64/deadlock.exe"
	$"../../../../../SetupModding".setup_modding(grab_game_info())
	OS.execute(applicationpath,[])


func _on_play_default_pressed():
	if applicationpath == "":
		applicationpath = ProfileManager.manager.profile.installation_folder_path + "/game/bin/win64/deadlock.exe"
	$"../../../../../SetupModding".unsetup_modding(grab_game_info())
	OS.execute(applicationpath,[])

#func _on_no_mods_start_pressed():
	#if applicationpath == "":
		#applicationpath = ProfileManager.manager.profile.installation_folder_path + "/game/bin/win64/deadlock.exe"
	#%SetupModding.unsetup_modding(grab_game_info())
	#OS.execute(applicationpath,[])
#
#func _on_mods_start_pressed():
	#if applicationpath == "":
		#applicationpath = ProfileManager.manager.profile.installation_folder_path + "/game/bin/win64/deadlock.exe"
	#%SetupModding.setup_modding(grab_game_info())
	#OS.execute(applicationpath,[])
