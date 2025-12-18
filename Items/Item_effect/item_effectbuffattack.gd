class_name ItemEffectDamageBoost
extends ItemEffect

@export var damage_bonus: int = 1
@export var duration: float = 5.0
@export var audio: AudioStream
@export var effect_animation: String = "damaged_buff"
@export var cost_hp: int = 1

func use() -> void:
	var player = PlayerManager.player
	if not player or not is_instance_valid(player):
		return

	# Trừ máu
	if player.hp <= cost_hp:
		return
	player.update_hp(-cost_hp)

	# Tăng damage
	var hurtbox = player.find_child("HurtBox", true, false) as HurtBox
	if not hurtbox:
		return
	hurtbox.damage += damage_bonus

	# Âm thanh
	if audio:
		var sfx = player.find_child("AudioStreamPlayer2D", true, false) as AudioStreamPlayer2D
		if sfx:
			sfx.stream = audio
			sfx.pitch_scale = randf_range(0.9, 1.1)
			sfx.play()

	# Animation
	var anim_player = player.find_child("EffectAnimationPlayer", true, false) as AnimationPlayer
	var original_length := 1.0
	if anim_player and not effect_animation.is_empty() and anim_player.has_animation(effect_animation):
		var anim = anim_player.get_animation(effect_animation)
		original_length = anim.length
		anim.length = duration
		anim.loop_mode = Animation.LOOP_NONE
		anim_player.play(effect_animation)

	# Reset damage sau duration (dùng Timer, KHÔNG await)
	if duration > 0:
		var timer = Timer.new()
		timer.wait_time = duration
		timer.one_shot = true
		timer.autostart = true
		player.get_tree().root.add_child(timer)

		timer.timeout.connect(func():
			# Reset damage
			if hurtbox and is_instance_valid(hurtbox):
				hurtbox.damage = max(1, hurtbox.damage - damage_bonus)

			# Dừng animation (nếu cần)
			if anim_player and is_instance_valid(anim_player):
				if anim_player.is_playing() and anim_player.current_animation == effect_animation:
					anim_player.stop()
				var anim = anim_player.get_animation(effect_animation)
				if anim:
					anim.length = original_length

			# Xóa timer
			timer.queue_free()
)
