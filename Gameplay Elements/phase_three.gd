extends Marker2D
var PLAYER = preload("res://Gameplay Elements/Bossfight/Phase 3/phase_3_player.tscn")
var MULTIHIT = preload("res://Gameplay Elements/Bossfight/Phase 3/phase_three_multi_hit.tscn")

var T1ATKS = [preload("res://Gameplay Elements/Bossfight/Phase 3/Tier 1 attacks/A.tscn"),preload("res://Gameplay Elements/Bossfight/Phase 3/Tier 1 attacks/B.tscn"),preload("res://Gameplay Elements/Bossfight/Phase 3/Tier 1 attacks/C.tscn"),preload("res://Gameplay Elements/Bossfight/Phase 3/Tier 1 attacks/D.tscn")]
var T2ATKS = [preload("res://Gameplay Elements/Bossfight/Phase 3/Tier 2 attacks/T2A.tscn"),preload("res://Gameplay Elements/Bossfight/Phase 3/Tier 2 attacks/T2B.tscn"),preload("res://Gameplay Elements/Bossfight/Phase 3/Tier 2 attacks/T2C.tscn")]
var T3ATKSH = []
var T3ATKSV = []
var FINALATK

var playerinst
var damageDealtTotal = 0
var damageDealtRound

#for testing:
func _ready():
	enter()

#STATE MACHINE FUNCTIONS

func enter():
	playerinst = PLAYER.instantiate()
	add_child(playerinst)
	visible = true
	executeAtk(500)
func update():
	pass
func exit():
	get_parent().progress()

#OTHER FUNCTIONS

func goDown():#function called by intermission player on space pressed
	pass

func playerDied():
	#play death anim w/ game paused and then call parent's playerdied func
	get_parent().resetTimer.start()
	get_tree().paused = true
	playerinst.queue_free()

#execute preset patterns in tiered order: easy, medium, hard (compound), then final
#the executed pattern should dictate WHEN the next one is to be executed, these functions should dictate WHICH pattern should be executed
func executeAtk(delay): #delay is ms
	$DelayTimer.wait_time = delay/1000.0
	$DelayTimer.start()

var tierAtkCnt = 0 #amount of attacks performed in this tier
var curtier = 1 #use same logic for tiers 1 and 2, new logic needed for tier 3 and final attack -- should be doable under the same function
func executeAtkCont(): #called by timer -- add logic here
	if curtier == 1:
		var atk = T1ATKS[randi_range(0,len(T1ATKS)-1)].instantiate()
		add_child(atk)
		atk.exec()
		tierAtkCnt += 1
		if tierAtkCnt == 1:#------------------------RAISE THIS FOR RELEASE
			curtier = 2
			tierAtkCnt = 0
	elif curtier == 2:
		var atk = T2ATKS[randi_range(0,len(T2ATKS)-1)].instantiate()
		add_child(atk)
		atk.exec()
		tierAtkCnt += 1
		if tierAtkCnt == 15:
			curtier = 3
			tierAtkCnt = 0
