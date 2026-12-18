extends Control
class_name DownloadBar

@export var mod_name : String
@export var modid : int = -1
var http : HTTPRequest

func setup(modname : String, mod_id : int):
	mod_name = modname
	modid = mod_id
	%Name.text = modname

func _process(_delta: float) -> void:
	if http:
		$ProgressBar.max_value = http.get_body_size()
		$ProgressBar.value = http.get_downloaded_bytes()

func set_download(link, fileid):
	$ProgressBar.value = 0.0
	http = $DownloadManager.download(link,fileid,modid)

func _on_download_manager_download_done() -> void:
	http = null
	$Cancel.hide()
	$ProgressBar.modulate = Color.GREEN
	$ProgressBar.show_percentage = false
	$ProgressBar.value = $ProgressBar.max_value

func _on_cancel_pressed() -> void:
	print("CANCEL WAS CALLED")
	http.cancel_request()
	$ProgressBar.modulate = Color.RED
	$ProgressBar.show_percentage = false
	%Name.text = "CANCELED"
	ProfileManager.remove_mod_entry(modid)
