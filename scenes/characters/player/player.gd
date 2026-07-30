class_name Player
extends CharacterBody3D

const MAX_ANGLE_LOOK_UP := deg_to_rad(70)
const MAX_ANGLE_LOOK_DOWN := deg_to_rad(-70)


# 鼠标灵敏度
@export var mouse_sensitivity: float = 0.002
@export var walk_speed: float = 3
@export var run_speed: float = 5
# 加速度
@export var acceleration: float = 30
@export var jump_force: float = 12
@export var gravity: float = 0.98

@onready var camera: Camera3D = %Camera3D
@onready var animation_player: AnimationPlayer = $character/AnimationPlayer

var input_dir : Vector2 = Vector2.ZERO

func _ready() -> void:
	# 捕获鼠标。鼠标将被隐藏，其位置被锁定在窗口管理器窗口的中心。
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
func _process(_delta: float) -> void:
	input_dir = Input.get_vector("strafe_left", "strafe_right", "backward", "forward")
	
func _physics_process(delta: float) -> void:
	check_jump_input()
	process_gravity()
	var input_3d_space := Vector3(input_dir.x, 0, -input_dir.y)
	var target_speed := run_speed if Input.is_action_pressed("run") else walk_speed
	var desired_velocity := transform.basis * input_3d_space * target_speed
	# 速度有个缓冲
	if input_3d_space == Vector3.ZERO:
		# 防止影响y轴的跳跃
		velocity.x = move_toward(velocity.x, 0, acceleration * delta)
		velocity.z = move_toward(velocity.z, 0, acceleration * delta)
	else:
		velocity.x = move_toward(velocity.x, desired_velocity.x, acceleration * delta)
		velocity.z = move_toward(velocity.z, desired_velocity.z, acceleration * delta)
	move_and_slide()
	
	# 简单的动画播放逻辑
	var horizotal_velocity := Vector3(velocity.x, 0, velocity.z)
	if horizotal_velocity.length_squared() > 0.1 and is_on_floor():
		animation_player.play("run")
	else:
		animation_player.play("idle")

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		# 鼠标左右移动
		rotate_y(-event.relative.x * mouse_sensitivity)
		# 鼠标上下移动
		camera.rotate_x(-event.relative.y * mouse_sensitivity)
		# 限制上下角度
		camera.rotation.x = clampf(camera.rotation.x, MAX_ANGLE_LOOK_DOWN, MAX_ANGLE_LOOK_UP)
		
func check_jump_input() -> void:
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = jump_force

func process_gravity() -> void:
	if not is_on_floor():
		velocity.y -= gravity
