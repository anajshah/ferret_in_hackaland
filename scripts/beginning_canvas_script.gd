extends NinePatchRect

@onready var label = $Label
@onready var texture_rect = $TextureRect 

var dialogue_pool = [
	{"text": "Man... I am sooo tired. I hate being in debt.", "image": "res://assets/scene_images/Untitled_Artwork 249.png"},
	{"text": "Hopefully this new job in Vermont pays enough for me to get out \nof it.", "image": "res://assets/scene_images/Untitled_Artwork 249.png"},
	{"text": "Hi there could I get one ticket to Shenzhen please?", "image": "res://assets/scene_images/Untitled_Artwork 250.png"},
	{"text": "Thinking- This guy looks so strange. Oh well...", "image": "res://assets/scene_images/Untitled_Artwork 250.png"},
	{"text": "Hmmm, let's see where my station is.", "image": "res://assets/Untitled_Artwork 265.png"},
	{"text": "Is that a DECIMAL??? Where the heck is this station. \n I've never seen anything like it!", "image": "res://assets/Untitled_Artwork 265.png"},
	{"text": "Also, since when were the tickets purple and sparkley...", "image": "res://assets/Untitled_Artwork 265.png"}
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
				get_tree().change_scene_to_file("res://scenes/train_puzzle.tscn")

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
	
