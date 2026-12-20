@tool
extends Node
class_name GameBananaCaller

#@export_tool_button("Call") var action = request
@export var itemtype : String = ""
@export var searchbar : LineEdit

@export_category("List Section")
@export var sort : String = "id" #id, name , udate
@export var direction : String = "asc"
@export var page : int = 1
@export var last_action : String = "" ## is used for context pagination
@export var search_order : String = "" ## is used for context pagination
@export var spinbox : SpinBox
@export_category("Item Data")
@export var itemid : int = 20948 ## 20948 : deadlock page number GameBanana
@export var fields : String = ""
@export var modlist : Control
@export var owned_modlist : Control

const modbox = preload("res://Scenes/UIComponents/mod_box.tscn")
var mod_id_array = []


func _ready() -> void:
	if not Engine.is_editor_hint(): 
		clear_list(modlist)
		clear_list(owned_modlist)
		request_new()
	
	page = 1
	pagelabelupdate()

func request_new():
	set_last_action("new")
	var url = "https://api.gamebanana.com/Core/List/New"
	url += "?page=" + str(page)
	url += "&itemtype=Mod"
	url += "&gameid=" + str(itemid)
	call_url(url, _http_request_new_completed)

func request_search(text : String):
	set_last_action("search")
	if text.length() <=1: request_new();return
	text = text.replace(" ","-")
	var url = "https://gamebanana.com/apiv11/Util/Search/Results?_sSearchString="
	url += text
	url += "&_nPage=" + str(page)
	url += "&_sModelName=Mod"
	url += "&_sOrder=" + search_order
	url += "&_idGameRow=" + str(itemid)
	print(url)
	call_url(url, _http_request_search_completed)

func call_url(url, connect_callable:Callable):
	var http = HTTPRequest.new()
	http.request_completed.connect(connect_callable)
	add_child(http)
	var error = http.request(url,[],HTTPClient.METHOD_GET)
	assert(error == 0, "ERROR TA MERE LA PUTE LA")

func _http_request_new_completed(_result, _response_code, _headers, body):
	var json = JSON.new()
	json.parse(body.get_string_from_utf8())
	var response = json.get_data()
	
	for i in response:
		set_mod_box(i[1],modlist)

func _http_request_search_completed(_result, _response_code, _headers, body):
	var json = JSON.new()
	json.parse(body.get_string_from_utf8())
	var response = json.get_data()
	
	#print(_response_code)
	#print(response["_aRecords"])
	print('-----------\n')
	if response==null : request_new()
	for i in response["_aRecords"]:
		#print(i["_sName"])
		set_mod_box(i["_idRow"],modlist)
# ------------------------------------------------------------------------------ UI
func clear_list(list):
	for child in list.get_children():
		child.queue_free()

func set_mod_box(modid,list):
	var mb:ModBox = modbox.instantiate()
	list.add_child(mb)
	mb.start(int(modid))

func set_last_action(action:String):
	if action != last_action:
		last_action = action
		spinbox.value = 1

# ------------------------------------------------------------------------------ requests
func _on_spin_box_value_changed(value: float) -> void:
	page = int(value)
	match last_action:
		"new","" :
			request_new()
		"search":
			request_search(searchbar.text)
	clear_list(modlist)

func _on_search_pressed() -> void:
	request_search(searchbar.text)
	clear_list(modlist)
	print("Searching for %s", searchbar.text)

func _on_search_text_submitted(_new_text: String) -> void:
	request_search(searchbar.text)
	clear_list(modlist)
	print("Searching for %s", searchbar.text)

func _on_tab_container_tab_changed(tab: int) -> void:
	if tab==1: ## if tab is not owned mods tabs
		clear_list(owned_modlist)
		searchbar.text = ""
		for modid in ProfileManager.profile.installed_mods.keys():
			set_mod_box(modid,owned_modlist)
	if tab==0:
		clear_list(modlist)
		request_new()
	if tab==2:
		%CustomPathBody/PathEdit.text = ProfileManager.profile.installation_folder_path

func _on_trending_item_selected(index: int) -> void:
	match index:
		0 : search_order = "best_match"
		1 : search_order = "popularity"
		2 : search_order = "date"
		3 : search_order = "udate"
	_on_search_pressed()


func _on_next_button_pressed():
	page += 1
	pagelabelupdate()
	match last_action:
		"new","" :
			request_new()
		"search":
			request_search(searchbar.text)
	clear_list(modlist)

func _on_back_button_pressed():
	if page == 1:
		return
	page -= 1
	pagelabelupdate()
	match last_action:
		"new","" :
			request_new()
		"search":
			request_search(searchbar.text)
	clear_list(modlist)

func pagelabelupdate():
	%PageLabel.text = "Page %d" % page
