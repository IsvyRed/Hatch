extends Marker2D
var VERTATK = preload("res://Gameplay Elements/Bossfight/Phase 3/vert_attack.tscn")
var HORATK = preload("res://Gameplay Elements/Bossfight/Phase 3/hor_attack.tscn")


var curX = -400
var curY = -400
func exec():
	for i in range(3):
		var vertInst = VERTATK.instantiate()
		vertInst.position = position
		vertInst.position.x = curX
		curX += 200
		add_child(vertInst)
		vertInst.attack(1.5,false)
		var horInst = HORATK.instantiate()
		horInst.position = position
		horInst.position.y = curY
		curY += 200
		add_child(horInst)
		horInst.attack(1.5,true)


func quit():
	get_parent().executeAtk(20)
	queue_free()
