extends Camera3D

# 修正这里：类型必须是 Node3D (或者是 Marker3D)
# 意思说：这个变量接受任何属于 "3D节点" 类型的东西
@export var target_node: Node3D 

# 跟随的平滑度
@export var smooth_speed: float = 3.0

func _process(delta):
	# 这一步一定要有 check，防止没赋值报错
	if target_node:
		var target_xform = target_node.global_transform
		global_transform = global_transform.interpolate_with(target_xform, smooth_speed * delta)
