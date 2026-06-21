extends TextureRect
#ai used to fiz all of this. sorry
# Minimum size so the player can't shrink it to nothing
@export var min_size: Vector2 = Vector2(50, 50)

var is_dragging: bool = false
var is_stretching: bool = false
var drag_offset: Vector2 = Vector2.ZERO
var aspect_ratio: float = 1.0

@onready var handle: Control = $ResizeHandle

func _ready() -> void:
	if texture:
		aspect_ratio = texture.get_size().x / texture.get_size().y
		if size.x < min_size.x or size.y < min_size.y:
			size.x = 400
			size.y = size.x / aspect_ratio
	else:
		aspect_ratio = size.x / size.y
	
	gui_input.connect(_on_rect_gui_input)
	handle.gui_input.connect(_on_handle_gui_input)

func _process(_delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	
	if is_dragging:
		global_position = mouse_pos - drag_offset
		
	elif is_stretching:
		var mouse_velocity = Input.get_last_mouse_velocity()
		
		if mouse_velocity.length() > 0:
			var growth = mouse_velocity.x * _delta
			
			if abs(mouse_velocity.y) > abs(mouse_velocity.x):
				growth = (mouse_velocity.y * aspect_ratio) * _delta
				
			var new_width = max(size.x + growth, min_size.x)
			var new_height = new_width / aspect_ratio
			
			size = Vector2(new_width, new_height)

func _on_rect_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			is_dragging = true
			drag_offset = get_global_mouse_position() - global_position
		else:
			is_dragging = false

func _on_handle_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			is_stretching = true
			get_viewport().set_input_as_handled()
		else:
			is_stretching = false

func _input(event: InputEvent) -> void:

	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
		is_dragging = false
		is_stretching = false
