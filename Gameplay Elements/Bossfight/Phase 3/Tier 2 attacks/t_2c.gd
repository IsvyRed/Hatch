extends Marker2D
var VERTATK = preload("res://Gameplay Elements/Bossfight/Phase 3/vert_attack.tscn")
var HORATK = preload("res://Gameplay Elements/Bossfight/Phase 3/hor_attack.tscn")
var SNIPE = preload("res://Gameplay Elements/Bossfight/Phase 3/boss_snipe.tscn")


var curX = -400

func exec():
	for i in range(5):
		if curX != 0:
			var vertInst = VERTATK.instantiate()
			vertInst.position = position
			vertInst.position.x = curX
			add_child(vertInst)
			vertInst.attack(1.0,false)
		curX += 200
	var snipe = SNIPE.instantiate()
	snipe.position = Globals.player.position
	add_child(snipe)
	snipe.attack(1.0)
	

func quit():
	get_parent().executeAtk(20)
	queue_free()
