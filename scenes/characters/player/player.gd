class_name Player
extends CharacterBody3D

const MAX_ANGLE_LOOK_UP := deg_to_rad(70)
const MAX_ANGLE_LOOK_DOWN := deg_to_rad(-70)

# 鼠标灵敏度
@export var mouse_sensitivity: float = 0.002
@onready var camera: Camera3D = %Camera3D

func _ready() -> void:
	# 捕获鼠标。鼠标将被隐藏，其位置被锁定在窗口管理器窗口的中心。
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		# 鼠标左右移动
		rotate_y(-event.relative.x * mouse_sensitivity)
		# 鼠标上下移动
		camera.rotate_x(-event.relative.y * mouse_sensitivity)
		# 限制上下角度
		camera.rotation.x = clampf(camera.rotation.x, MAX_ANGLE_LOOK_DOWN, MAX_ANGLE_LOOK_UP)
