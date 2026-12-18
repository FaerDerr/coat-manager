extends Control
class_name ModBox

var modid : int
var is_nsfw : bool
var file_found_online_scene = "res://Scenes/UIComponents/files_found.tscn"

var files_downloaded : int = 0
var files_to_download : int = 0

# ------------------------------------------------------------------------------ Integration
## This is the equivalent of _ready. When we load the modbox, this should be called right after entering the tree.
func start(mod_id:int):
	modid = mod_id
	request_mod("Mod", mod_id,"name,description,Preview().sSubFeedImageUrl(),Nsfw().bIsNsfw()")

## this is a defered setup, when the request_mod() func has done its job, we setup the UI
func setup(modname:String, description:String, icon_url:String, nsfw:bool):
	%Name.text = modname
	%Desc.text = description
	%Desc.tooltip_text = description
	is_nsfw = nsfw
	
	request_img(icon_url) 
	nsfwfilter()
	check_mod_owned()

## UI func that change the state of the ModBox depending on the save file.
func check_mod_owned():
	var is_owned : bool = ProfileManager.profile.installed_mods.keys().has(modid) 
	%DeleteMod.visible = is_owned
	%Download.visible = not is_owned
	if is_owned:
		%Download.disabled = false
		%Download.text = "Download Mod"

## UI func that shows the nsfw blur is the mod is flagged nsfw in the save file.
func nsfwfilter(): %NSFW.visible = is_nsfw

# ------------------------------------------------------------------------------ Requests

## request mod infos : item type should be mod, id the Gamebanana id of the mod, and fields can be changed.
## this is using v7 gamebanana's API iirc
func request_mod(item_type : String, item_id:int, item_fields:String):
	var url := "https://api.gamebanana.com/Core/Item/Data?itemtype=" + item_type
	url += "&itemid=" + str(item_id)
	url += "&fields=" + item_fields
	call_url(url, _http_request_mod_complete)

## helper func. helps code stay clean, request images url for the mobbox icon specifically.
## SHOULD NOT BE USED in any other context.
func request_img(url:String):
	call_url(url, _http_request_img_complete)

## Now that we saved all the mod infos in the save files, we can start downloading.
func procede_downloads(rep):
	for fileid in ProfileManager.profile.installed_mods[str(modid)]:
		print(rep[fileid])
		request_download(rep[fileid]["_sDownloadUrl"],fileid)

## Endpoint function of the download request from the user. Whether you chose multiple files online,
## or if you just clicked and it worked, this is the final call from the modbox in that sequence.
func request_download(link,fileid):
	Downloads.queue_download(link, fileid, modid, %Name.text)

## helper function that is tasked to grab all the infos of files of the remote mod.
## this will tell us if user input is need ot not.
func grab_files():
	var url = "https://api.gamebanana.com/Core/Item/Data?itemtype=Mod"
	url += "&itemid=" + str(modid)
	url += "&fields=Files().aFiles()" 
	call_url(url,http_request_grab_files_complete)
# ------------------------------------------------------------------------------ API CALLS

## this snippet is used for async url call resolutions. set an url, a func name (callable) and whenever
## the http calls resolves, the callable will be.. well, called.
func call_url(url, connect_callable:Callable):
	var http = HTTPRequest.new()
	http.request_completed.connect(connect_callable)
	add_child(http)
	var error = http.request(url,[],HTTPClient.METHOD_GET)
	assert(error == 0, "Something went wrong, check URL")

## request_img endpoint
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
		ProfileManager.profile.installed_mods[str(modid)][fileid]["last_update"] = rep[fileid]["_tsDateAdded"]
		#print(rep)
	files_to_download = 1
	procede_downloads(rep)

func _http_download_complete(result,_response_code,_headers,_body):
	if result != OK : push_error("DOWNLOAD FAILED")
	print("download DONE")
	files_downloaded += 1
	if files_to_download == files_downloaded:
		FileManager.file_manager.download_done(modid)
		check_mod_owned()

func _http_request_mod_complete(_result, _response_code, _headers, body):
	var json = JSON.new()
	json.parse(body.get_string_from_utf8())
	var rep = json.get_data()
	
	if rep[0] == null : return
	#print(rep[0],rep[1],rep[2],rep[3])
	setup(rep[0],rep[1],rep[2],rep[3])

# ------------------------------------------------------------------------------ SIGNALS
func _on_files_selected(files_selected : Array ):# [id, download url, lastupdate]
	var files = []
	#print(files_selected)
	files_to_download = files_selected.size()
	for file in files_selected:
		var strid = str(file[0])
		files.append(strid)
		ProfileManager.add_file_entry(modid,strid)
		ProfileManager.profile.installed_mods[str(modid)][strid]["last_update"] = file[2]
		request_download(file[1],strid)
	print(files)

func _on_download_pressed() -> void:
	grab_files()
	files_downloaded = 0
	files_to_download = 0
	%Download.disabled = true
	%Download.text = "Downloading..."
	hide()

func _on_delete_mod_pressed() -> void:
	ProfileManager.remove_mod_entry(modid)
	check_mod_owned()
