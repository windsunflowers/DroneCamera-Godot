extends PathFollow3D

# 定义巡航速度 (单位：米/秒，取决于你的模型比例)
@export var speed: float = 75

# 定义是否循环飞行
@export var loop_flight: bool = true

func _ready():
	# 确保开始时在路径起点
	progress = 0
	
	# 启用平滑旋转，这样无人机转弯时会自然朝向前方
	rotation_mode = PathFollow3D.ROTATION_ORIENTED

func _process(delta):
	# progress 是 PathFollow3D 的内置属性，代表在路径上行走的距离（米）
	# delta 是两帧之间的时间差，乘以 delta 保证速度平滑且与帧率无关
	progress += speed * delta
	
	# 如果不想要自动循环（Godot默认progress超过路径长度会自动归零循环）
	# 可以手动控制：
	if not loop_flight and progress_ratio >= 1.0:
		set_process(false) # 到达终点停止
		print("巡航结束")
