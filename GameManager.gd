extends Node3D  # <--- 注意！老板是 Node3D，不是 CharacterBody3D

# --- 获取引用 ---
@onready var path_follow = $Path3D/PathFollow3D
@onready var auto_drone = $Path3D/PathFollow3D/drone
@onready var auto_cam = $Path3D/PathFollow3D/drone/Camera3D

@onready var manual_drone = $ManualDrone
@onready var manual_cam = $ManualDrone/Camera3D

var is_manual_mode = false

func _ready():
	# 游戏开始：进入自动模式
	switch_to_auto()

func _input(event):
	if event.is_action_pressed("toggle_mode"):
		if is_manual_mode:
			switch_to_auto()
		else:
			switch_to_manual()

func switch_to_manual():
	is_manual_mode = true
	# 同步位置
	manual_drone.global_transform = auto_drone.global_transform
	manual_drone.velocity = Vector3.ZERO # 清空速度，防止乱飞
	
	# 切换显隐
	auto_drone.visible = false
	manual_drone.visible = true
	
	# 切换控制权
	path_follow.process_mode = Node.PROCESS_MODE_DISABLED
	manual_drone.process_mode = Node.PROCESS_MODE_INHERIT
	
	manual_cam.current = true
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	print("切换到：手动接管")

func switch_to_auto():
	is_manual_mode = false
	
	manual_drone.visible = false
	auto_drone.visible = true
	
	manual_drone.process_mode = Node.PROCESS_MODE_DISABLED
	path_follow.process_mode = Node.PROCESS_MODE_INHERIT
	
	auto_cam.current = true
	print("切换到：自动巡航")
	
func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"): # 默认是 ESC 键
		if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		else:
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
