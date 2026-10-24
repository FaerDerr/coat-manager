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

func _ready() -> void:
	request()

func request():
	var url := "https://api.gamebanana.com/Core/Item/Data?itemtype=" + itemtype
	url += "&itemid=" + str(itemid)
	url += "&fields=" + fields 
	call_url(url)

func request_section():
	var url := "https://api.gamebanana.com/Core/List/Section?itemtype=" + itemtype
	url += "&sort=" + sort
	url += "&direction=" + direction
	url += "&page=" + str(page)
	 
	call_url(url)

func request_test():
	var url = "https://api.gamebanana.com/Core/List/New"
	url += "?page=" + str(page)
	url += "&itemtype=Mod"
	url += "&gameid=" + str(itemid)
	print(url)
	call_url(url)

func call_url(url):
	var http = HTTPRequest.new()
	http.request_completed.connect(self._http_request_completed)
	add_child(http)
	var error = http.request(url,[],HTTPClient.METHOD_GET)
	assert(error == 0, "ERROR TA MERE LA PUTE LA")

func _http_request_completed(result, response_code, headers, body):
	var json = JSON.new()
	json.parse(body.get_string_from_utf8())
	var response = json.get_data()
	print(response)
	print(result)
	#print(response_code)
	#print(headers)
	print("----- ")
	

func _on_httpcall_pressed() -> void:
	request_test()
