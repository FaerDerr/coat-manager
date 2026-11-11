extends Control
class_name ModBox

var modid : int
var is_nsfw : bool
var file_found_online_scene = "res://Scenes/UIComponents/files_found.tscn"

# ------------------------------------------------------------------------------ Integration
func start(mod_id:int):
	modid = mod_id
	request_mod("Mod", mod_id,"name,description,Preview().sSubFeedImageUrl(),Nsfw().bIsNsfw()")

func setup(modname:String, description:String, icon_url:String, nsfw:bool):
	%Name.text = modname
	%Desc.text = description
	%Desc.tooltip_text = description
	is_nsfw = nsfw
	request_img(icon_url)
	nsfwfilter()

func nsfwfilter():
	if is_nsfw == true:
		%NSFW.visible = true

# ------------------------------------------------------------------------------ API CALLS

func call_url(url, connect_callable:Callable):
	var http = HTTPRequest.new()
	http.request_completed.connect(connect_callable)
	add_child(http)
	var error = http.request(url,[],HTTPClient.METHOD_GET)
	assert(error == 0, "ERROR TA MERE LA PUTE LA")

func _http_request_img_complete(_result,_response_code,_headers,body):
	var img = Image.new()
	#if img.load_png_from_buffer(body) != OK and img.load_jpg_from_buffer(body) != OK:
		#return
	img.load_jpg_from_buffer(body)
	var text = ImageTexture.create_from_image(img)
	%Icon.texture = text

## now that we have all the info from the online files, we request a download
func http_request_grab_files_complete(_result,_res_code,_head,body):
	var json = JSON.new()
	json.parse(body.get_string_from_utf8())
	var rep = json.get_data()[0] # for some reason, it's an array
	
	ProfileManager.add_mod_entry(modid)

	if rep.size() > 1:
		var inst = load(file_found_online_scene).instantiate()
		inst.connect("files_selected",_on_files_selected)
		add_child(inst)
		inst.setup(rep)
		inst.popup()
		return
	#else
	print(rep.keys())
	for fileid in rep.keys():
		ProfileManager.add_file_entry(modid,fileid)
		ProfileManager.profile.installed_mods[modid][fileid]["last_update"] = rep[fileid]["_tsDateAdded"]
		#print(rep)
		
	procede_downloads(rep)

func procede_downloads(rep):
	var idx:int=0
	for fileid in ProfileManager.profile.installed_mods[modid]:
		request_download(rep[fileid]["_sDownloadUrl"],idx)

func request_download(link,idx):
	print(link)
	var http = HTTPRequest.new()
	add_child(http)
	http.request_completed.connect(_http_download_complete)
	var path = ProfileManager.profile.addon_path + "/temp" + str(idx)
	http.set_download_file(path)
	var request = http.request(link)
	if request != OK : push_error("Http request fail")
	ProfileManager.manager.save()
	
	print(" --------------------- ")
	print("download START")

func request_mod(item_type : String, item_id:int, item_fields:String):
	var url := "https://api.gamebanana.com/Core/Item/Data?itemtype=" + item_type
	url += "&itemid=" + str(item_id)
	url += "&fields=" + item_fields
	call_url(url, _http_request_mod_complete)

func _http_download_complete(result,_response_code,_headers,_body):
	if result != OK : push_error("DOWNLOAD FAILED")
	print("download DONE")
	FileManager.file_manager.download_done(modid)

func _http_request_mod_complete(_result, _response_code, _headers, body):
	var json = JSON.new()
	json.parse(body.get_string_from_utf8())
	var rep = json.get_data()
	
	if rep[0] == null : return
	#print(rep[0],rep[1],rep[2],rep[3])
	setup(rep[0],rep[1],rep[2],rep[3])

func request_img(url:String):
	call_url(url, _http_request_img_complete)

func grab_files():
	var url = "https://api.gamebanana.com/Core/Item/Data?itemtype=Mod"
	url += "&itemid=" + str(modid)
	url += "&fields=Files().aFiles()" 
	call_url(url,http_request_grab_files_complete)

# ------------------------------------------------------------------------------ SIGNALS
func _on_files_selected(files_selected : Array ):# [id, download url, lastupdate]
	var files = []
	var idx:int=0
	#print(files_selected)
	
	for file in files_selected:
		files.append(file[0])
		ProfileManager.add_file_entry(modid,file[0])
		ProfileManager.profile.installed_mods[modid][file[0]]["last_update"] = file[2]
		request_download(file[1],idx)
		idx+=1
	
	print(files)

func _on_download_pressed() -> void:
	grab_files()
