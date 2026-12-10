extends Control
class_name DownloadBar

@export var mod_name : String
@export var modid : int = -1

func setup(modname : String):
	mod_name = modname
	%Name.text = modname

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
