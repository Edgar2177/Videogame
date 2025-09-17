extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@onready var animationPlayer = $AnimationPlayer
@onready var sprite2D = $Sprite2D

var is_attacking = false

func _physics_process(delta: float) -> void:
	# gravedad
	if not is_on_floor():
		velocity += get_gravity() * delta

	# salto
	if Input.is_action_just_pressed("ui_accept") and is_on_floor() and not is_attacking:
		velocity.y = JUMP_VELOCITY

	# movimiento (solo si no ataca)
	var direction := 0
	if not is_attacking:
		direction = Input.get_axis("ui_left", "ui_right")
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()
	
	# animaciones normales
	if not is_attacking:
		animations(direction)

	# voltear sprite
	if direction == 1:
		sprite2D.flip_h = false
	elif direction == -1:
		sprite2D.flip_h = true

	# ataque con X
	if Input.is_action_pressed("attack") and not is_attacking:
		print("ATAQUE!")  # Debug para confirmar
		start_attack()


func animations(direction):
	if is_on_floor():
		if direction == 0:
			animationPlayer.play("IDLE")
		else:
			animationPlayer.play("RUN")
	else:
		if velocity.y < 0:
			animationPlayer.play("JUMP")
		elif velocity.y > 0:
			animationPlayer.play("FALL")


func start_attack():
	is_attacking = true
	animationPlayer.play("ATTACK")
	await animationPlayer.animation_finished
	is_attacking = false
