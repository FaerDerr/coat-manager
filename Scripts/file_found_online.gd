extends AcceptDialog
class_name FilesFound

var select_file_option_scene = "res://Scenes/UIComponents/select_file_option.tscn"

func setup(filelist : Dictionary):
	print(filelist)
	for i in filelist.keys():
		var inst = load(select_file_option_scene).instantiate()
		if filelist[i].keys().has("_sDescription"):
			inst.setfile(filelist[i]["_sFile"], filelist[i]["_sDescription"])
		else:
			inst.setfile(filelist[i]["_sFile"], "No description found")
		
		%List.add_child(inst)
	show()

func _on_confirmed() -> void:
	# TODO
	queue_free()
