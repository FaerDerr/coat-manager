extends Control
class_name ModBox

var download_url : String

func setup(modname:String, icon_url:String, description:String, url:String):
	%Name.text = modname
	%Desc.text = description
	%Desc.tooltip_text = description
	download_url = url
	request_img(icon_url)

func call_url(url, connect_callable:Callable):
	var http = HTTPRequest.new()
	http.request_completed.connect(connect_callable)
	add_child(http)
	var error = http.request(url,[],HTTPClient.METHOD_GET)
	assert(error == 0, "ERROR TA MERE LA PUTE LA")

func _http_request_img_complete(_result,_response_code,_headers,body):
	print(body)
	var img = Image.new()
	if img.load_png_from_buffer(body) != OK and img.load_jpg_from_buffer(body) != OK:
		return

	var text = ImageTexture.create_from_image(img)
	%Icon.texture = text

func request_img(url:String):
	call_url(url, _http_request_img_complete)

func _on_download_pressed() -> void:
	#TODO : donwload file and place it in SaveManager
	pass
