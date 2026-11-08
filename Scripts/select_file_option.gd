extends Container
## Small class used in FilesFound Class, used to let the user select which files they
## want to be downloaded
class_name SelectFileOption

var is_checked : bool = false
var filename : String = ""

## called when instancing the class to show the user
## that previously that file was checked on download
func setcheck(is_on : bool):
	is_checked = is_on
	%Check.button_pressed = is_checked

## called when instancing the class to show the user
## that previously that file was checked on download
## AND when creating it at download
func setfile(file_name : String):
	filename = file_name
	%FileName.text = filename

func _on_check_toggled(toggled_on: bool) -> void:
	is_checked = toggled_on
