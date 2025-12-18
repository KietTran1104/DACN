extends Control
const MAIN_GAME_PATH = "res://Levels/Area01/01.tscn"
const  START_LEVEL:String= "res://Levels/Area01/01.tscn"
func _ready() -> void:
	$TitleMusic.play()
	pass


func _on_start_button_pressed() -> void:
	$TitleMusic.stop()
	LevelManager.load_new_level(MAIN_GAME_PATH, "", Vector2.ZERO)
	pass # Replace with function body.


func _on_load_button_pressed() -> void:
	if FileAccess.file_exists(SaveManager.SAVE_PATH + "save.sav"):
		$TitleMusic.stop()
		SaveManager.load_game()
	else:
		print("Không tìm thấy file lưu!")
		pass
	pass # Replace with function body.


func _on_quit_button_pressed() -> void:
	get_tree().quit()
	pass # Replace with function body.
