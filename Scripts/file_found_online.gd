extends AcceptDialog
class_name FilesFound

var select_file_option_scene = "res://Scenes/UIComponents/select_file_option.tscn"

func setup(filelist : Array):
	print(str(filelist))
	for i in filelist:
		var inst = select_file_option_scene.instantiate()
		inst.setfile(i.name)
		%List.add_child(inst)

func _on_confirmed() -> void:
	# TODO
	queue_free()
