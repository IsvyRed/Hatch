extends Marker2D
var VERTATK = preload("res://Gameplay Elements/Bossfight/Phase 3/vert_attack.tscn")
var HORATK = preload("res://Gameplay Elements/Bossfight/Phase 3/hor_attack.tscn")

func exec():
	_on_sweep_cycle_timeout()
	$SweepCycle.start()

var curPosY = -400

#horizontal sweeping slashes (downward)
func _on_sweep_cycle_timeout():
	if curPosY <= 400:
		var horInst = HORATK.instantiate()
		horInst.position = position
		horInst.position.y = curPosY
		curPosY += 200
		add_child(horInst)
		horInst.attack(1,true)

func quit():
	get_parent().executeAtk(200)
	$ExtraTime.start()


func free():
	queue_free()
