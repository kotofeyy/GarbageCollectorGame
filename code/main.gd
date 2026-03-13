extends Node2D

@onready var rigid_body_2d: RigidBody2D = $RigidBody2D


func _ready() -> void:
	pass
	#rigid_body_2d.apply_central_impulse(Vector2(500, 0)) 



func _process(delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	# Вычисляем вектор направления к мыши
	var direction = mouse_pos - rigid_body_2d.global_position
	var target_angle = direction.angle()
	var angle_diff = wrapf(target_angle - rotation, -PI, PI)
	# Устанавливаем скорость (умножаем на коэффициент скорости, например 10)
	rigid_body_2d.linear_velocity = direction * 10
	#rigid_body_2d.angular_velocity = angle_diff * 10
