extends Node
## this class is only used to take care of downloading mods.
class_name DownloadManager

var modid : int = -1
signal download_done

func call_url(url, connect_callable:Callable):
	var http = HTTPRequest.new()
	http.request_completed.connect(connect_callable)
	add_child(http)
	var error = http.request(url,[],HTTPClient.METHOD_GET)
	assert(error == 0, "Something went wrong, check URL")

func download(link, fileid, mod_id):
	modid = mod_id
	
	var http = HTTPRequest.new()
	add_child(http)
	http.request_completed.connect(_http_download_complete)
	
	print(">>>>> Download START")
	DirAccess.make_dir_absolute(ProfileManager.profile.addon_path + "/temp") ## we create a folder
	var path = ProfileManager.profile.addon_path + "/temp/" + str(fileid) ## we download the compressed files
	http.set_download_file(path)
	var request = http.request(link)
	if request != OK : push_error("Http request fail")
	ProfileManager.manager.save()
	return http

func _http_download_complete(result,_response_code,_headers,_body):
	if result != OK : push_error("DOWNLOAD FAILED")
	print("download DONE")
	FileManager.file_manager.download_done(modid)
	download_done.emit()
