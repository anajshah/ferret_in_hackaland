extends NinePatchRect

@onready var label = $Label

var dialog_lines = [
	"Help our ferret friend find station 620!",
	"Use the ticket to find the station numbers",
	"Use the bottom right corner of the ticket to make it larger \nand the top left to drag it.",
	"Use the arrow keys to move the ferret around",
	"Use the clear part of th ticket to form the number 620 to \nfind the hidden station!"
]
var current_line = 0
var is_typing = false

func _ready():
	self.show()
	self.modulate.a = 1.0
	display_line()

func _input(event):
	if event.is_action_pressed("ui_accept"):
		if is_typing:
			label.visible_ratio = 1.0
			is_typing = false
		else:
			current_line += 1
			if current_line < dialog_lines.size():
				display_line()
			else:
				queue_free()

func display_line():
	label.text = dialog_lines[current_line]
	label.visible_ratio = 0.0
	is_typing = true
	
	var tween = get_tree().create_tween()
	tween.tween_property(label, "visible_ratio", 1.0, 2.0)
	tween.finished.connect(func(): is_typing = false)
