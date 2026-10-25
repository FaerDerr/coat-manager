extends Control
class_name ModBox

var download_url : String

func setup(modname:String, icon:Texture2D, description:String, url:String):
	%Name.text = modname
	%Icon.texture = icon
	%Desc.text = description
	%Desc.tooltip_text = description
	download_url = url

func _on_download_pressed() -> void:
	#TODO : donwload file and place it in String
	pass # Replace with function body.
