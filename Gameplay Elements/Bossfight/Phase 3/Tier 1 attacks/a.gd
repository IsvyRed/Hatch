extends Marker2D
var VERTATK = preload("res://Gameplay Elements/Bossfight/Phase 3/vert_attack.tscn")
var HORATK = preload("res://Gameplay Elements/Bossfight/Phase 3/hor_attack.tscn")

func exec():
	_on_sweep_cycle_timeout()
	$SweepCycle.start()

var curPosX = -400

#Vertical sweeping slashes (left to right)
func _on_sweep_cycle_timeout():
	if curPosX <= 400:
		var vertInst = VERTATK.instantiate()
		vertInst.position = position
		vertInst.position.x = curPosX
		curPosX += 200
		add_child(vertInst)
		vertInst.attack(1,false)

#queue next attack before freeing itself to create a small amount of stacking
func quit():
	get_parent().executeAtk(200)
	$ExtraTime.start()


func free():
	queue_free()
