extends CanvasLayer

signal start_game

func update_score(value):
	$MarginContainer/Score.text = str(value)
	
func update_timer(value):
	$MarginContainer/Time.text = str(value)
	
func show_message(text):
	$Message.text = text
	$Message.show()
	$MessageShowTimer.start()

func show_game_over():
	show_message("Game Over")
	await $MessageShowTimer.timeout
	$StartButton.show()
	$Message.text = "Coin Dash!"
	$Message.show()

func _on_message_show_timer_timeout() -> void:
	$Message.hide()

func _on_start_button_pressed() -> void:
	$StartButton.hide()
	$Message.hide()
	# emit은 내가 만든 custom signal 연결을 발동하는 것
	start_game.emit()
