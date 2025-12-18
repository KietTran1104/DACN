class_name ItemEffectInvulnerability
extends ItemEffect

@export var invulnerability_duration : float = 5.0
@export var audio : AudioStream
@export var effect_animation : String = "invulnerable"

func use() -> void:
	var player = PlayerManager.player
	if player == null:
		return
	
	player.make_invulnerable(invulnerability_duration)
	
	if audio:
		PauseMenu.play_audio(audio)
	
	var effect_player = player.get_node("EffectAnimationPlayer") as AnimationPlayer
	if effect_player == null or effect_animation.is_empty():
		return
	
	if not effect_player.has_animation(effect_animation):
		push_warning("Animation '%s' not found!" % effect_animation)
		return
	
	var anim = effect_player.get_animation(effect_animation)
	anim.loop_mode = Animation.LOOP_LINEAR
	anim.length = invulnerability_duration
	
	effect_player.play(effect_animation)
	
	# TẠO TIMER ĐỘC LẬP – KHÔNG DÙNG AWAIT
	var timer = Timer.new()
	timer.wait_time = invulnerability_duration
	timer.one_shot = true
	timer.autostart = true
	
	# Thêm timer vào cây cảnh (player là Node → ok)
	player.add_child(timer)
	
	# Dừng animation khi timer hết
	timer.timeout.connect(func():
		if effect_player.is_playing():
			effect_player.stop()
		# Reset animation
		anim.loop_mode = Animation.LOOP_NONE
		anim.length = 1.0
		# Xóa timer để tránh rác
		timer.queue_free()
)
