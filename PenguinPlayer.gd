extends CharacterBody2D

const speed = 300
const jump_velocity = -450
@onready var sprite : AnimatedSprite2D = $AnimatedSprite2D

var gravity:float = 980
var facing = 1

func update_animation(di: float) -> void:
	if not is_on_floor():
		sprite.play("jump")
	elif di!=0:
		sprite.play("run")
	else:
		sprite.play("idle")

func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		velocity.y += gravity*delta
		
	var di = Input.get_axis("move_left","move_right")
		
	if di!=0:
		facing = sign(di)
	velocity.x = di*speed
			
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity
			
	update_animation(di)
	
	sprite.flip_h = facing<0
	move_and_slide()
