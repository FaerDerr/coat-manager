@tool
extends HBoxContainer
## Class made for allowing Path browsing / path writing.
class_name PathBrowser

## text displayed next to the line_edit
@export var info_text : String = "Default_info_text :" :
	set(value): info_text = value; _on_info_text_change()
## default place_holder_text
@export var place_holder_text : String = "" :
	set(value): place_holder_text = value; _on_place_holder_text_change()
## default text for the browse button
@export var browse_button_text : String = "Browse" :
	set(value): browse_button_text = value; _on_browse_button_text_change()

## this will be where the folder path grabed by the PathBrowser component
## will be saved when the user clicks "ok" on the FileDialog
@export var saved_property : String

@export_group("Node References")
@export var info_text_label : Label
@export var path_edit_line_edit : LineEdit
@export var browse_button_button : Button

# ------------------------------------------------------------------------------ SETS (tooling)

func _on_info_text_change(): info_text_label.text = info_text
func _on_place_holder_text_change(): path_edit_line_edit.placeholder_text = place_holder_text
func _on_browse_button_text_change():browse_button_button.text = browse_button_text

# ------------------------------------------------------------------------------ METHODS

func _ready() -> void:
	%FileDialog.hide()

# ------------------------------------------------------------------------------ SIGNALS

func _on_browse_button_pressed() -> void:
	%FileDialog.popup()

func _on_file_dialog_dir_selected(dir: String) -> void:
	path_edit_line_edit.text = dir
	ProfileManager.manager.profile.set(saved_property,dir)
	ProfileManager.manager.save()

func _on_path_edit_text_changed(new_text: String) -> void:
	path_edit_line_edit.text = new_text
	ProfileManager.manager.profile.set(saved_property,new_text)
	ProfileManager.manager.save()
