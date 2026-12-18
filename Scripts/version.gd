extends Label
class_name VersionLabel

func _ready():
	text = "v." + ProjectSettings.get_setting("application/config/version")
