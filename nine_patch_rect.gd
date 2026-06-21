extends NinePatchRect

@onready var label = $Label
@onready var texture_rect = $TextureRect

var dialogue_pool = [
	{"text": "Here is your solution!!", "image": "res://assets/Screenshot 2026-06-21 at 10.17.56 AM.png"},
	{"text": "Woah thats so cool it says 620!!", "image": "res://assets/Untitled_Artwork 268.png"},
	{"text": "BOOM", "image": "res://assets/Untitled_Artwork 267.png"},
	{"text": "AHHHHH. What the hack!?!?!?!", "image": "res://assets/Untitled_Artwork 267.png"},
	{"text": "Woah is that a portal?!?!", "image": "res://assets/Untitled_Artwork 269.png"},
	{"text": "I wonder what it looks like inside!", "image": "res://assets/Untitled_Artwork 269.png"},
	{"text": "YYAYAYAYAYYAY CONGRATS!!!!! \nHave some cake with Orpheus and Heidi.", "image": "res://assets/Untitled_Artwork 270.png"}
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
			if current_line < dialogue_pool.size():
				display_line()
			else:
				pass
				
func display_line():
	var current_data = dialogue_pool[current_line]
	
	label.text = current_data["text"]
	
	var texture_path = current_data["image"]
	texture_rect.texture = load(texture_path)
	
	label.visible_ratio = 0.0
	is_typing = true
	
	var tween = get_tree().create_tween()
	tween.tween_property(label, "visible_ratio", 1.0, 1.0)
	tween.finished.connect(func(): is_typing = false)
	
