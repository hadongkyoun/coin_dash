extends Area2D

signal pickup # 동전에 닿았을 때 발신할 시그널
signal hurt # 장애물에 닿았을 때 발신할 시그널

# 인스펙터 노출 및 필요 변수 정의
@export var speed = 350
var velocity = Vector2.ZERO
# 플레이어 이동 한계를 위한 맵 사이즈 
var screensize = Vector2.ZERO

func _process(delta):
	# 이동
	velocity = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	position += velocity * speed * delta
	# 이동 한계점 설정
	position.x = clamp(position.x, 0, screensize.x)
	position.y = clamp(position.y, 0, screensize.y)
	
	# 애니메이션
	# 벡터 크기 판단
	if velocity.length() > 0 :
		$AnimatedSprite2D.animation = "run"
	else:
		$AnimatedSprite2D.animation = "idle"
	if velocity.x != 0 :
		$AnimatedSprite2D.flip_h = velocity.x < 0

# 게임 시작시 실행 함수 ( 내장함수 아니다 )
func start():
	set_process(true)
	position = screensize/2
	$AnimatedSprite2D.animation = "idle"

# 죽었을때 실행 함수
func die():
	$AnimatedSprite2D.animation = "hurt"
	set_process(false)

# 충돌 시 행동 설정
func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("coins"):
		area.pickup()
		pickup.emit("coin")
	if area.is_in_group("powerups"):
		area.pickup()
		pickup.emit("powerup")
	if area.is_in_group("obstacles"):
		hurt.emit()
		die()
