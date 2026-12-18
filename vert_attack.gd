extends Area2D
#parent calls attack function with desired warning time for player, then the timer signals enable collision that search for player and subsequently delete this node
var ATTACKANIM = preload("res://Gameplay Elements/Bossfight/Phase 3/vert_attack_anim.tscn")

var frame = 0
var horizontal = false
var called = false

#this script handles both horizontal and vertical attacks, only difference is the sprites -- use argument in attack function to dictate orientation
func attack(warningTime, horArg): #warning time in seconds here
	called = true
	horizontal = horArg
	$WarningSprite.visible = true
	$WarningSprite.play()
	$WarningTimer.wait_time = warningTime
	$LifespanOffset.wait_time = warningTime+0.20
	%WarningTimer.start()
	$LifespanOffset.start()

func _on_warning_timer_timeout():
	var animInst = ATTACKANIM.instantiate()
	animInst.position = position
	add_sibling(animInst)
	$WarningSprite.visible = false
	if horizontal:
		animInst.rotation = PI/2
	set_collision_mask_value(3,true)

func _on_lifespan_offset_timeout():
	queue_free()

func _on_area_entered(area):
	area.die()
	print(area)


func _on_warning_sprite_animation_finished():
	$WarningSprite.visible = false
