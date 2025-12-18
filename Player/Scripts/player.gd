class_name Player extends CharacterBody2D

var cardinal_direction :Vector2 =Vector2.DOWN
var direction : Vector2 = Vector2.ZERO


signal  player_damaged(hurt_box : HurtBox)
@onready var animation_player : AnimationPlayer = $AnimationPlayer 
@onready var sprite : Sprite2D = $Sprite2D
@onready var state_machine : PlayerStateMachine = $StateMachine
@onready var hurt_box : HurtBox = $Interations/HurtBox
@onready var effect_animation_player : AnimationPlayer =$EffectAnimationPlayer
@onready var hit_box : HitBox = $HitBox
var invulnerable : bool = false
var hp: int = 6
var max_hp : int = 6


signal DirectionChanged( new_direction : Vector2 )
func _ready():

	PlayerManager.player = self
	state_machine.Initialize(self)
	hit_box.Damaged.connect(_take_damage)
	update_hp(0)
	pass
func _process(_delta):
	# Lấy input từ bàn phím
	#direction.x = Input.get_action_strength("right") - Input.get_action_strength("left")
	#direction.y = Input.get_action_strength("down") - Input.get_action_strength("up")

	direction = Vector2(
		Input.get_axis("left", "right"),
		Input.get_axis("up", "down")
	)

	# Chuẩn hóa vector direction (nếu không thì khi đi chéo sẽ nhanh hơn)
	if direction.length() > 0:
		direction = direction.normalized()

	pass


func _physics_process( _delta ):
	move_and_slide()


func SetDirection() -> bool:  	
	var new_dir : Vector2 = cardinal_direction
	if direction == Vector2.ZERO:
		return  false
	if direction.y == 0:
	
		new_dir = Vector2.LEFT if direction.x < 0 else  Vector2.RIGHT
	elif direction.x == 0 :
		new_dir = Vector2.UP if direction.y < 0 else  Vector2.DOWN
	if new_dir == cardinal_direction :
		return false
	cardinal_direction = new_dir
	DirectionChanged.emit( new_dir )
	sprite.scale.x = -1  if cardinal_direction == Vector2.LEFT else  1 
	
	return true




func UpdateAnimation(state) -> void:
	animation_player.play(state + "_" + AnimDirection() )	
	pass
	
	
func AnimDirection() -> String:
	if cardinal_direction == Vector2.DOWN:
		return "down"
	elif cardinal_direction == Vector2.UP:
		return "up"
	else :
		return "side"
func _take_damage( _hurt_box: HurtBox )-> void :
	if invulnerable == true:
		return
	if hp >0:
		update_hp(-_hurt_box.damage)
		player_damaged.emit(hurt_box)
		
	pass
func update_hp(delta:int)->void:
	hp = clampi(hp + delta,0,max_hp)
	PlayerHud.update_hp(hp,max_hp )
	pass
func make_invulnerable(_duration : float = 1.0) -> void:
	invulnerable = true
	hit_box.monitoring = false

	await get_tree().create_timer(_duration).timeout

	invulnerable = false
	hit_box.monitoring = true
	pass
func  revice_player()->void:
	update_hp(99)
	state_machine.ChangeState($StateMachine/Idle)
