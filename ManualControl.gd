extends CharacterBody3D # <--- 注意！员工是 CharacterBody3D

@export var move_speed: float = 30.0
@export var mouse_sensitivity: float = 0.003
@onready var camera = $Camera3D

func _input(event):
	# 只有在手动模式且鼠标被锁定时才旋转视角
	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		camera.rotate_x(-event.relative.y * mouse_sensitivity)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-90), deg_to_rad(90))

func _physics_process(delta):
	var input_dir = Input.get_vector("fly_left", "fly_right", "fly_forward", "fly_back")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * move_speed
		velocity.z = direction.z * move_speed
	else:
		velocity.x = move_toward(velocity.x, 0, move_speed)
		velocity.z = move_toward(velocity.z, 0, move_speed)

	# 升降
	if Input.is_action_pressed("fly_up"):
		velocity.y = move_speed
	elif Input.is_action_pressed("fly_down"):
		velocity.y = -move_speed
	else:
		velocity.y = move_toward(velocity.y, 0, move_speed)

	move_and_slide()
