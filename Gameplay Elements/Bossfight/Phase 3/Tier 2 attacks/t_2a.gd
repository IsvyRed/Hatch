extends Marker2D
var VERTATK = preload("res://Gameplay Elements/Bossfight/Phase 3/vert_attack.tscn")
var HORATK = preload("res://Gameplay Elements/Bossfight/Phase 3/hor_attack.tscn")

func exec():
	_on_sweep_cycle_timeout()
	$SweepCycle.start()
var cnt = 0
var curXL = -400
var curXR = 400
func _on_sweep_cycle_timeout():
	if cnt < 3:
		var vertInst = VERTATK.instantiate()
		vertInst.position = position
		vertInst.position.x = curXL
		curXL += 200
		add_child(vertInst)
		vertInst.attack(1.0,false)
		var vertInst1 = VERTATK.instantiate()
		vertInst1.position = position
		vertInst1.position.x = curXR
		curXR -= 200
		add_child(vertInst1)
		vertInst1.attack(1.0,false)
	cnt += 1

func quit():
	get_parent().executeAtk(20)
	queue_free()
