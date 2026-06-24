extends Node
class_name QuestManager

# QuestManager.gd
# Sistema modular de misiones para MeaCore Quest.

signal quest_accepted(quest_id)
signal quest_completed(quest_id)
signal quest_objective_updated(quest_id, objective_type, progress)

enum ObjectiveType { GATHER, DEFEAT, TALK, EXPLORE }

var active_quests = {}
var completed_quests = []

# Base de datos de misiones (podría cargarse desde JSON)
var quest_db = {
	"q_001": {
		"title": "Recolección en el Bosque",
		"description": "Recoge 5 hierbas medicinales.",
		"objectives": [{"type": ObjectiveType.GATHER, "target": "item_herb", "required": 5}],
		"rewards": {"exp": 100, "gold": 50, "items": ["potion_hp"]}
	},
	"q_002": {
		"title": "La Amenaza Slime",
		"description": "Derrota 10 Slimes en las llanuras.",
		"objectives": [{"type": ObjectiveType.DEFEAT, "target": "mob_slime", "required": 10}],
		"rewards": {"exp": 250, "gold": 100}
	}
}

func accept_quest(quest_id: String):
	if quest_db.has(quest_id) and not active_quests.has(quest_id) and not completed_quests.has(quest_id):
		# Inicializar progreso de objetivos
		var progress = []
		for obj in quest_db[quest_id]["objectives"]:
			progress.append({"current": 0, "completed": false})
			
		active_quests[quest_id] = {
			"data": quest_db[quest_id],
			"progress": progress
		}
		emit_signal("quest_accepted", quest_id)
		print("[QuestSystem] Misión aceptada: ", quest_db[quest_id]["title"])

func update_objective(objective_type: int, target_id: String, amount: int = 1):
	for quest_id in active_quests.keys():
		var quest = active_quests[quest_id]
		var objectives = quest["data"]["objectives"]
		var all_completed = true
		
		for i in range(objectives.size()):
			var obj = objectives[i]
			if obj["type"] == objective_type and obj["target"] == target_id:
				if not quest["progress"][i]["completed"]:
					quest["progress"][i]["current"] += amount
					if quest["progress"][i]["current"] >= obj["required"]:
						quest["progress"][i]["current"] = obj["required"]
						quest["progress"][i]["completed"] = true
					emit_signal("quest_objective_updated", quest_id, objective_type, quest["progress"][i]["current"])
			
			if not quest["progress"][i]["completed"]:
				all_completed = false
		
		if all_completed:
			complete_quest(quest_id)

func complete_quest(quest_id: String):
	if active_quests.has(quest_id):
		var quest = active_quests[quest_id]
		
		# Entregar recompensas (integración con Inventario/Clases)
		var rewards = quest["data"]["rewards"]
		_grant_rewards(rewards)
		
		active_quests.erase(quest_id)
		completed_quests.append(quest_id)
		emit_signal("quest_completed", quest_id)
		print("[QuestSystem] Misión completada: ", quest["data"]["title"])

func _grant_rewards(rewards: Dictionary):
	# Aquí llamaríamos a los managers de inventario y progreso
	if rewards.has("exp"): print("[QuestSystem] EXP Ganada: ", rewards["exp"])
	if rewards.has("gold"): print("[QuestSystem] Oro Ganado: ", rewards["gold"])
	if rewards.has("items"): print("[QuestSystem] Items Ganados: ", items)
