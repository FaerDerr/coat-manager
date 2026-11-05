extends Control

var applicationpath = ""
var setup = "res://Scripts/setup_modding.gd"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	pass

func _on_no_mods_start_pressed():
	if applicationpath == "":
		applicationpath = ProfileManager.manager.profile.installation_folder_path + "/game/bin/win64/deadlock.exe"
	%SetupModding.unsetup_modding(ProfileManager.manager.profile.addon_path)
	OS.execute(applicationpath,[])


func _on_mods_start_pressed():
	if applicationpath == "":
		applicationpath = ProfileManager.manager.profile.installation_folder_path + "/game/bin/win64/deadlock.exe"
	%SetupModding.setup_modding(ProfileManager.manager.profile.addon_path)
	OS.execute(applicationpath,[])
