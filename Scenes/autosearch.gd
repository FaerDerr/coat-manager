extends Node

var autofind = true
var useros : String

# Called when the node enters the scene tree for the first time.
func _ready():
	if autofind == true:
		findos()

func findos():
	match OS.get_name():
		"Windows", "UWP":
			print("Windows detected")
			useros = "Windows"
		"macOS":
			print("MacOS detected")
			useros = "Mac"
		"Linux", "FreeBSD", "NetBSD", "OpenBSD", "BSD", "X11":
			print("Linux detected")
			useros = "Linux"
