extends Marker2D
var VERTATK = preload("res://Gameplay Elements/Bossfight/Phase 3/vert_attack.tscn")
var HORATK = preload("res://Gameplay Elements/Bossfight/Phase 3/hor_attack.tscn")

func exec():
	_on_sweep_cycle_timeout()
	$SweepCycle.start()


#Alternating vertical and horizontal pattern (no vertical or horizontal overlap

var pattern = 0
func _on_sweep_cycle_timeout():
	if pattern == 0:
		var tempX = -400
		for i in range(3):
			var vertInst = VERTATK.instantiate()
			vertInst.position = position
			vertInst.position.x = tempX
			tempX += 400
			add_child(vertInst)
			vertInst.attack(1.5,false)
	if pattern == 1:
		var tempY = 400
		for i in range(3):
			var horInst = HORATK.instantiate()
			horInst.position = position
			horInst.position.y = tempY
			tempY -= 400
			add_child(horInst)
			horInst.attack(1.5,true)
	pattern += 1

func quit():
	get_parent().executeAtk(100)
	queue_free()
