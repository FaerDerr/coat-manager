extends AcceptDialog
class_name FilesFound

var select_file_option_scene = "res://Scenes/UIComponents/select_file_option.tscn"
signal files_selected ## emited when the user validate the popup with files.

func setup(filelist : Dictionary):
	for i in filelist.keys():
		var inst = load(select_file_option_scene).instantiate()
		if filelist[i].keys().has("_sDescription"):
			inst.setfile(filelist[i]["_sFile"], filelist[i]["_sDescription"], filelist[i]["_tsDateAdded"])
		else:
			inst.setfile(filelist[i]["_sFile"], "", filelist[i]["_tsDateAdded"])
		inst.fileid = i
		inst.filedownload = filelist[i]["_sDownloadUrl"]
		%List.add_child(inst)
	show()

func _on_confirmed() -> void:
	var files_ids = []
	
	for child in %List.get_children():
		if child.is_checked:
			files_ids.append([child.fileid, child.filedownload, child.filelastupdate])
	#print(files_ids)
	if files_ids == [-1] : return
	files_selected.emit(files_ids)
	queue_free()
