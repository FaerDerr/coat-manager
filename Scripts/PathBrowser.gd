@tool
extends HBoxContainer
## Class made for allowing Path browsing / path writing.
class_name PathBrowser


@export var info_text : String = "Default_info_text :"
@export var default_path : String = ".../..."
@export var browse_button_text : String = "Browse"

@export_group("Node References")
@export var info_text_label : Label
@export var path_edit_line_edit : LineEdit
@export var browse_button_button : Button
