extends CanvasLayer
var hearts : Array[HeartGUI]=[]
@onready var game_over : Control = $Control/GameOver
@onready var anim_player : AnimationPlayer =$Control/GameOver/AnimationPlayer
@onready var ContinueButton : Button = $Control/GameOver/VBoxContainer/ContinueButton
@onready var  TitleButton : Button = $Control/GameOver/VBoxContainer/TitleButton
@onready var audio : AudioStreamPlayer2D = $Control/AudioStreamPlayer2D
# Called when the node enters the scene tree for the first time.
func _ready():
	for child in $Control/HFlowContainer.get_children():
		if child is HeartGUI:
			hearts.append( child )
			child.visible = false
	ContinueButton.pressed.connect(load_game)
	TitleButton.pressed.connect(title_screen)
	LevelManager.level_load_starter.connect(hide_game_over_screen)
	pass # Replace with function body.
func update_hp ( _hp : int , _max_hp : int )->void:
	update_max_hp(_max_hp)
	for i in _max_hp:
		update_heart(i,_hp)
	pass
func update_heart(_index : int , _hp : int )->void:
	var _value : int  = clampi(_hp - _index*2 ,0,2)
	hearts[_index].value = _value
	pass
func update_max_hp(_max_hp : int )->void:
	var _heart_count : int = roundi(_max_hp * 0.5)
	for  i in hearts.size():
		if i< _heart_count :
			hearts[i].visible=true
		else:
			hearts[i].visible=false
	pass
func show_game_over_screen()->void:
	game_over.visible=true
	game_over.mouse_filter = Control.MOUSE_FILTER_STOP
	var can_continue : bool = SaveManager.get_save_file() 

	anim_player.play("show_game_over")
	await  anim_player.animation_finished
	if can_continue == true:
		ContinueButton.grab_focus()
	else:
		TitleButton.grab_focus()
func hide_game_over_screen()->void:
	game_over.visible = false
	game_over.mouse_filter =Control.MOUSE_FILTER_IGNORE
	game_over.modulate=Color(1,1,1,0)
	
func play_audio(_a:AudioStream)->void:
	audio.stream=_a
	audio.play()
func load_game()->void:
	await fade_to_black()
	SaveManager.load_game()
	pass
func title_screen() -> void:
	await fade_to_black()
	LevelManager.load_new_level("res://TitleScreen/TitleScreen.tscn","",Vector2.ZERO)
func fade_to_black()->bool:
	anim_player.play("fade_to_black")
	await  anim_player.animation_finished
	PlayerManager.player.revice_player()
	return true
