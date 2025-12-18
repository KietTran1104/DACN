class_name State_Attack extends State
@onready var walk : State = $"../Walk"
@onready var attack = $"."
@onready var idle : State = $"../Idle" 
var attacking : bool  = false 
@export var attack_cooldown_time: float = 0.3 
var on_cooldown: bool = false # Cờ để kiểm tra nhân vật có đang trong thời gian nghỉ không
@export_range(1,20,0.5)var decelerate_speed : float =5.0 
@export var attack_sound : AudioStream
@onready var audio : AudioStreamPlayer2D = $"../../Audio/AudioStreamPlayer2D"
@onready var animation_player : AnimationPlayer = $"../../AnimationPlayer"
@onready var attack_anim : AnimationPlayer =$"../../Sprite2D/AttackEffectSprite/AnimationPlayer"
@onready var hurt_box : HurtBox = $"../../Interations/HurtBox"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func Enter() -> void:
	player.UpdateAnimation("attack") 
	attack_anim.play("attack_" + player.AnimDirection())
	animation_player.animation_finished.connect(EndAttack)
	
	audio.stream = attack_sound
	audio.pitch_scale = randf_range(0.9,1.1) 
	audio.play()
	attacking=true
	await get_tree().create_timer(0.075).timeout
	if attacking:
		hurt_box.monitoring = true
	pass
func Exit() -> void:
	animation_player.animation_finished.disconnect(EndAttack)
	attacking=false
	await  get_tree().create_timer(0.075).timeout
	hurt_box.monitoring = false
	pass
func Process(_delta: float) -> State:
	
	player.velocity -= player.velocity * decelerate_speed *_delta
	
	if attacking == false and on_cooldown == false: 
		if player.direction == Vector2.ZERO:
			return idle	
		else:
			return walk
			
	return null
func Physics( _delta : float ) -> State:
	return null 
func HandleInput( _event: InputEvent ) -> State:
	return null
func EndAttack(_newAniName : String) -> void:
	# Bắt đầu thời gian hồi chiêu (Cooldown)
	on_cooldown = true
	
	# Tạo Timer để chờ quãng nghỉ
	# Dùng await để giữ luồng code cho đến khi timer kết thúc
	await get_tree().create_timer(attack_cooldown_time).timeout
	
	# Sau khi Timer kết thúc, mới cho phép nhân vật thoát khỏi trạng thái Attack
	on_cooldown = false
	attacking = false # Đặt lại attacking = false để logic Process cho phép thoát trạng thái
