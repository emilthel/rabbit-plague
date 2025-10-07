extends CharacterBody2D
class_name Enemy

const SPEED = 10000
const GRAVITY = 12000

@onready var left_ray: RayCast2D = $LeftRay
@onready var right_ray: RayCast2D = $RightRay
@onready var turn_cooldown_timer: Timer = $TurnCooldownTimer
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D
 
var dir: int = 1
var can_turn = true

func _on_edge() -> bool:
	if left_ray.is_colliding() and not right_ray.is_colliding():
		return true
	elif not left_ray.is_colliding() and right_ray.is_colliding():
		return true
	else:
		return false

func _physics_process(delta: float) -> void:
	velocity = up_direction.rotated(PI/2) * dir * SPEED * delta
	velocity += up_direction * -GRAVITY * delta
	move_and_slide()
	
	if _on_edge() and can_turn:
		dir *= -1
		can_turn = false
		turn_cooldown_timer.start()
		anim.flip_h = not anim.flip_h
		

func _on_turn_cooldown_timer_timeout() -> void:
	can_turn = true


func _on_player_detect_area_body_entered(body: Node2D) -> void:
	if body is Player:
		var direction_to_player = global_position.direction_to(body.global_position)
		body.enter_dead_state(direction_to_player)
#
#const MAX_SPEED = 100
#const ACC = 25000
#const JUMP_VELOCITY = 600
#const GRAVITY = 1250
#
#enum{IDLE, WALK, AIR, EDGE, DEAD}
#
#var state = IDLE
#var want_to_jump: bool = false
#var jump_buffer: float = 0.0
#var edge_input_x: float = 0.0
#var direction = 1
#var hitting_player = false
#
#@onready var left_ray: RayCast2D = $LeftRay
#@onready var right_ray: RayCast2D = $RightRay
#@onready var player = $"../Player"
#
## Called when the node enters the scene tree for the first time.
#func _ready() -> void:
	#pass # Replace with function body.
#
#
################ GENERAL HELP FUNCTIONS ########################
#func _movement(delta: float, input_x: float) -> void:
	#if up_direction.is_equal_approx(Vector2.UP) or up_direction.is_equal_approx(Vector2.DOWN):
		#if input_x != 0:
			#velocity.x =  move_toward(velocity.x, input_x*MAX_SPEED*(-sin(up_direction.angle())), ACC*delta)
		#else:
			#velocity.x = move_toward(velocity.x, 0, ACC*delta)
			#
		#velocity.y += -up_direction.y * GRAVITY * delta
		#apply_floor_snap()
		#move_and_slide()
	#else:
		#if input_x != 0:
			#velocity.y =  move_toward(velocity.y, input_x*MAX_SPEED*(cos(up_direction.angle())), ACC*delta)
		#else:
			#velocity.y = move_toward(velocity.y, 0, ACC*delta)
		#velocity.x += -up_direction.x * GRAVITY * delta
		#apply_floor_snap()
		#move_and_slide()
	#
#func _on_edge() -> String:
	#if left_ray.is_colliding() and not right_ray.is_colliding():
		#return "right"
	#elif not left_ray.is_colliding() and right_ray.is_colliding():
		#return "left"
	#else:
		#return ""
#
## Called every frame. 'delta' is the elapsed time since the previous frame.
#func _physics_process(delta: float) -> void:
	#_movement(delta, direction)
	#if _on_edge() == "left":
		#direction = 1
	#if _on_edge() == "right":
		#direction = -1
	#if hitting_player:
		#var direction_to_player = (global_position-player.global_position).normalized()
		#player._take_damage(direction_to_player*-200)
				#
#func _on_player_detect_area_body_entered(body: Node2D) -> void:
	#hitting_player = true
#
#
#func _on_player_detect_area_body_exited(body: Node2D) -> void:	
	#hitting_player = false
