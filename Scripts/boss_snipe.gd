extends Marker2D

func attack(warningTime):
	$AnimatedSprite2D.play()
	$WarningTimer.wait_time = warningTime
	$WarningTimer.start()
	


func _on_warning_timer_timeout():
	collision_
