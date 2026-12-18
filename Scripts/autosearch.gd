extends Node

var autofind = true
var useros : String
var envusername : String
var foundpath : String
var notfound = false


func start():
	if not ProfileManager.profile.installation_folder_path == "":
		return
	
	autosearch()
	if not notfound:
		ProfileManager.profile.installation_folder_path = foundpath
		ProfileManager.manager.save()
		%CustomPathBody.path_edit_line_edit.text = foundpath


func autosearch():
	if autofind == true:
		findos()
		pathsearching()
		if notfound:
			print("Game path not found")
		else:
			print("the path is located in ", foundpath)
		autofind = false

func findos():
	match OS.get_name():
		"Windows", "UWP":
			print("Windows detected")
			useros = "Windows"
		"macOS":
			print("MacOS detected")
			useros = "Mac"
			envusername = OS.get_environment("HOME")
		"Linux", "FreeBSD", "NetBSD", "OpenBSD", "BSD", "X11":
			print("Linux detected")
			useros = "Linux"
			envusername = OS.get_environment("HOME")

func pathsearching():
	#tries possible locations for the Deadlock folder
	var path : String
	if useros == "Windows":
		
		if DirAccess.dir_exists_absolute("C:/Program Files (x86)/Steam/steamapps/common/Deadlock"):
			path = "C:/Program Files (x86)/Steam/steamapps/common/Deadlock"
		
		if DirAccess.dir_exists_absolute("C:/Program Files (x86)/SteamLibrary/steamapps/common/Deadlock"):
			path = "C:/Program Files (x86)/SteamLibrary/steamapps/common/Deadlock"
		
		if DirAccess.dir_exists_absolute("D:/SteamLibrary/steamapps/common/Deadlock"):
			path = "D:/SteamLibrary/steamapps/common/Deadlock"
		
		if DirAccess.dir_exists_absolute("D:/Steam/steamapps/common/Deadlock"):
			path = "D:/Steam/steamapps/common/Deadlock"
		
		if DirAccess.dir_exists_absolute("E:/SteamLibrary/steamapps/common/Deadlock"):
			path = "E:/SteamLibrary/steamapps/common/Deadlock"
		
		if DirAccess.dir_exists_absolute("E:/Steam/steamapps/common/Deadlock"):
			path = "E:/Steam/steamapps/common/Deadlock"
		
		if DirAccess.dir_exists_absolute("F:/SteamLibrary/steamapps/common/Deadlock"):
			path = "F:/SteamLibrary/steamapps/common/Deadlock"
		
		if DirAccess.dir_exists_absolute("F:/Steam/steamapps/common/Deadlock"):
			path = "F:/Steam/steamapps/common/Deadlock"
		
		if DirAccess.dir_exists_absolute("G:/SteamLibrary/steamapps/common/Deadlock"):
			path = "G:/SteamLibrary/steamapps/common/Deadlock"
		
		if DirAccess.dir_exists_absolute("G:/Steam/steamapps/common/Deadlock"):
			path = "G:/Steam/steamapps/common/Deadlock"
		
		if DirAccess.dir_exists_absolute("H:/SteamLibrary/steamapps/common/Deadlock"):
			path = "H:/SteamLibrary/steamapps/common/Deadlock"
		
		if DirAccess.dir_exists_absolute("H:/Steam/steamapps/common/Deadlock"):
			path = "H:/Steam/steamapps/common/Deadlock"
		
	elif useros == "Linux":
		
		if DirAccess.dir_exists_absolute("/%s/.steam/debian-installation/steamapps/common/Deadlock"%envusername):
			path = "/%s/.steam/debian-installation/steamapps/common/Deadlock"%envusername
		
		if DirAccess.dir_exists_absolute("/%s/.steam/steam/steamapps/common/Deadlock"%envusername):
			path = "/%s/.steam/steam/steamapps/common/Deadlock"%envusername
		
		elif DirAccess.dir_exists_absolute("/%s/.local/share/steam/steamapps/common/Deadlock"%envusername):
			path = "/%s/.local/share/steam/steamapps/common/Deadlock"%envusername
		
		elif DirAccess.dir_exists_absolute("/%s/snap/steam/common/.local/share/steam/steamapps/common/Deadlock"%envusername):
			path = "/%s/snap/steam/common/.local/share/steam//steamapps/common/Deadlock"%envusername
		
	elif useros == "Mac":
		
		if DirAccess.dir_exists_absolute("/%s/Library/Application Support/Steam/steamapps/common/Deadlock"%envusername):
			path = "/%s/Library/Application Support/Steam/steamapps/common/Deadlock"%envusername
	else:
		notfound = true
	
	foundpath = path
