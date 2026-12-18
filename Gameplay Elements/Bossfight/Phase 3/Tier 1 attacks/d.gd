extends Marker2D
var VERTATK = preload("res://Gameplay Elements/Bossfight/Phase 3/vert_attack.tscn")
var HORATK = preload("res://Gameplay Elements/Bossfight/Phase 3/hor_attack.tscn")

func exec():
	_on_sweep_cycle_timeout()
	$SweepCycle.start()

var pattern = 0
func _on_sweep_cycle_timeout():
	if pattern == 0:
		var curPosX = -400
		for i in range(3):
			var vertInst = VERTATK.instantiate()
			vertInst.position = position
			vertInst.position.x = curPosX
			curPosX += 200
			add_child(vertInst)
			vertInst.attack(1.5,false)
	elif pattern == 1:
		var curPosX = 400
		for i in range(3):
			var vertInst = VERTATK.instantiate()
			vertInst.position = position
			vertInst.position.x = curPosX
			curPosX -= 200
			add_child(vertInst)
			vertInst.attack(1.5,false)
	pattern += 1

func quit():
	get_parent().executeAtk(50)
	queue_free()
