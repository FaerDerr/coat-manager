extends Control
## Manager for all the mod downloads. you can call the static func queue_download() to 
## create a new DownloadBar class from anywhere.
class_name Downloads


@export var bar_container : Control
static var down_instance : Downloads
var queue : Array = []

var download_bar_path : String = "res://Scenes/UIComponents/download_bar.tscn"

# ------------------------------------------------------------------------------ Default Methods
func _ready() -> void:
	down_instance = self 
	clear_bars()

# ------------------------------------------------------------------------------ Static Methods

static func queue_download(link, fileid, modid, modname):
	print("Queuing download %s, LINK : %s" % [link, fileid])
	var inst = load(down_instance.download_bar_path).instantiate()
	down_instance.bar_container.add_child(inst)
	inst.setup(modname,modid)
	inst.set_download(link, fileid)
	down_instance.get_node("AnimationPlayer").play("bump")
	down_instance.queue.append(inst)

func start_next_dl():
	
	pass

# ------------------------------------------------------------------------------ Private Methods
func clear_bars():
	for i in bar_container.get_children():
		i.queue_free()
# ------------------------------------------------------------------------------ Signals

func _on_pressed() -> void:
	$Panel.visible = !$Panel.visible
	$Note.visible = false
