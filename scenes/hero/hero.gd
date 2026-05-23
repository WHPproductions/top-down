extends CharacterBody2D

@export var speed: float = 200.0

func _physics_process(delta: float) -> void:
	# 1. Mengambil input arah dari pemain (Up, Down, Left, Right)
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	# 2. Menghitung kecepatan berdasarkan arah
	if direction != Vector2.ZERO:
		velocity = direction * speed
		$AnimatedSprite2D.play("walk")
		
		## Mengubah arah pandang player tergantung input
		if direction.x >= 0:
			$AnimatedSprite2D.flip_h = false
		else :
			$AnimatedSprite2D.flip_h = true
	else:
		# Jika tidak ada input, karakter berhenti
		velocity = Vector2.ZERO
		$AnimatedSprite2D.play("idle")
	
	move_and_slide()
