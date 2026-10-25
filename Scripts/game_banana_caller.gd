@tool
extends Node
class_name GameBananaCaller

#@export_tool_button("Call") var action = request
@export var itemtype : String = ""
@export_category("List Section")
@export var sort : String = "id" #id, name , udate
@export var direction : String = "asc"
@export var page : int = 1
@export_category("Item Data")
@export var itemid : int = 20948 ## deadlock page number GameBanana
@export var fields : String = ""
# 20948
@export var modlist : Control
const modbox = preload("res://Scenes/UIComponents/mod_box.tscn")

func _ready() -> void:
	request_new()

func request_mod(item_type : String, item_id:int, item_fields:String):
	var url := "https://api.gamebanana.com/Core/Item/Data?itemtype=" + item_type
	url += "&itemid=" + str(item_id)
	url += "&fields=" + item_fields 
	call_url(url, _http_request_mod_complete)

func request_new():
	var url = "https://api.gamebanana.com/Core/List/New"
	url += "?page=" + str(page)
	url += "&itemtype=Mod"
	url += "&gameid=" + str(itemid)
	call_url(url, _http_request_new_completed)

#func request_section():
	#var url := "https://api.gamebanana.com/Core/List/Section?itemtype=" + itemtype
	#url += "&sort=" + sort
	#url += "&direction=" + direction
	#url += "&page=" + str(page)
	#call_url(url)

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
		request_mod("Mod", int(i[1]),"name,description,Preview().sSubFeedImageUrl()")

func _http_request_mod_complete(_result, _response_code, _headers, body):
	var json = JSON.new()
	json.parse(body.get_string_from_utf8())
	var rep = json.get_data()
	set_mod_box(rep[0],rep[1],rep[2])


# ------------------------------------------------------------------------------ UI
func clear_list():
	for child in modlist.get_children():
		child.queue_free()

func set_mod_box(itemname, itemdesc,itempreviewurl):
	var mb:ModBox = modbox.instantiate()
	modlist.add_child(mb)
	mb.setup(itemname,itempreviewurl,itemdesc,"")

# ------------------------------------------------------------------------------ requests

func _on_httpcall_pressed() -> void:
	request_new()

func _on_spin_box_value_changed(value: float) -> void:
	page = int(value)
	request_new()
