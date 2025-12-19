extends CanvasLayer
signal  shown
signal  hidden
const TITLE_SCREEN_PATH ="res://TitleScreen/TitleScreen.tscn"
@onready var  button_save : Button =$Control/VBoxContainer/Button_save
@onready var  button_load : Button =$Control/VBoxContainer/Button_load
@onready var item_description : Label = $Control/ItemDescription
@onready var audio_stream_player : AudioStreamPlayer =$Control/AudioStreamPlayer2D
var is_paused : bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide_pause_menu()
	button_save.pressed.connect(_on_save_pressed)
	button_load.pressed.connect(_on_load_pressed) 
	pass # Replace with function body.


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		if is_paused == false:
			if DialogSystem.is_active:
				return
			show_pause_menu()
			pass
		else:
			hide_pause_menu()
			pass
	get_viewport().set_input_as_handled()

func show_pause_menu() -> void:
	get_tree().paused = true
	visible = true
	is_paused = true
	shown.emit()

func hide_pause_menu() -> void:
	get_tree().paused = false
	visible = false
	is_paused = false
	hidden.emit()

func _on_save_pressed()->void:
	if is_paused == false:
		return
	SaveManager.save_game()
	hide_pause_menu()
	pass

func _on_load_pressed()->void:
	if is_paused == false:
		return
	SaveManager.load_game() 
	hide_pause_menu()
	pass
func update_item_description(new_text : String )->void :
	item_description.text = new_text
func play_audio (audio : AudioStream)->void:
	audio_stream_player.stream = audio
	audio_stream_player.play()


func _on_button_back_to_menu_pressed() -> void:
	if is_paused == false:
		return
	get_tree().paused = false
	get_tree().call_deferred("change_scene_to_file", TITLE_SCREEN_PATH)
	hide_pause_menu()
	pass # Replace with function body.
