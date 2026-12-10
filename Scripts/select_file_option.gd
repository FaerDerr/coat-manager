extends Container
## Small class used in FilesFound Class, used to let the user select which files they
## want to be downloaded
class_name SelectFileOption

var is_checked : bool = false
var filename : String = ""
var filedesc : String = ""
var fileid : int = -1 ## special id given by gamebanana, for online selection
var filedownload : String = ""
var filelastupdate : int = -1 ## server tick when file is added on gamebanana
var buttongroup : ButtonGroup ## this is used when FilesFound class is called whith

## called when instancing the class to show the user
## that previously that file was checked on download
func setcheck(is_on : bool):
	is_checked = is_on
	%Check.button_pressed = is_checked

## called when instancing the class to show the user
## that previously that file was checked on download
## AND when creating it at download
func setfile(file_name : String, file_desc : String, file_last_update : int):
	filename = file_name
	filedesc = file_desc
	filelastupdate = file_last_update
	%FileName.text = filename
	%FileDesc.text = filedesc
	
	if filedesc == "":
		%FileDesc.modulate = Color.GRAY
		%FileDesc.text = "No description found"
	else:
		%FileDesc.modulate = Color.WHITE

func _on_check_toggled(toggled_on: bool) -> void:
	is_checked = toggled_on
