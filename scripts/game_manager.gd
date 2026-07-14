# ============================================================
# autoloads/game_manager.gd — 全局游戏管理器（Autoload 单例）
# ============================================================
# 职责：管理游戏全局状态（分数、生命值、关卡进度）
# 特点：作为 Autoload，在所有场景中通过 GameManager.xxx 访问
# ============================================================

extends Node

# ===========================================
# region 信号定义
# ===========================================

## 分数变化时发出（新的总分）
signal score_changed(new_score: int)

## 生命值变化时发出（新的生命值）
signal health_changed(new_health: int)

## 玩家死亡时发出
signal player_died

## 玩家通关时发出（当前关卡号，总分）
signal level_completed(level_num: int, total_score: int)

## 游戏结束（生命值为0）时发出
signal game_over(final_score: int)

# endregion

# ===========================================
# region 游戏状态变量
# ===========================================

## 当前分数（金币数 × 分值）
var current_score: int = 0

## 当前生命值
var current_health: int = GameConstants.MAX_HEALTH

## 当前关卡号（从 1 开始）
var current_level: int = 1

## 每个关卡收集的金币数（用于星级评定）
var coins_collected_this_level: int = 0

## 最高分记录
var high_score: int = 0

## 关卡开始时间（用于计算用时）
var level_start_time: float = 0.0

## 玩家是否处于无敌状态（受伤后短暂无敌）
var is_invincible: bool = false

# endregion

# ===========================================
# region 生命周期
# ===========================================

func _ready() -> void:
	# 游戏启动时加载最高分存档
	_load_high_score()
	print("[GameManager] 游戏管理器初始化完成")
	print("[GameManager] 当前最高分：%d" % high_score)

# endregion

# ===========================================
# region 分数管理
# ===========================================

## 增加分数
func add_score(amount: int) -> void:
	current_score += amount
	score_changed.emit(current_score)


## 重置分数（新一局开始时调用）
func reset_score() -> void:
	current_score = 0
	coins_collected_this_level = 0
	score_changed.emit(current_score)

# endregion

# ===========================================
# region 生命值管理
# ===========================================

## 受到伤害
func take_damage() -> void:
	# 无敌状态下不受伤
	if is_invincible:
		return

	current_health -= GameConstants.DAMAGE_AMOUNT
	health_changed.emit(current_health)

	# 生命值为 0 → 游戏结束
	if current_health <= 0:
		current_health = 0
		game_over.emit(current_score)
		return

	# 受伤后进入短暂无敌状态
	_enter_invincibility()


## 重置生命值（新一局开始时调用）
func reset_health() -> void:
	current_health = GameConstants.MAX_HEALTH
	health_changed.emit(current_health)

# endregion

# ===========================================
# region 无敌状态
# ===========================================

## 进入无敌状态
func _enter_invincibility() -> void:
	is_invincible = true

	# 等待无敌时间结束后恢复
	await get_tree().create_timer(GameConstants.INVINCIBILITY_TIME).timeout
	is_invincible = false

# endregion

# ===========================================
# region 关卡管理
# ===========================================

## 开始新关卡
func start_level(level_num: int) -> void:
	current_level = level_num
	reset_score()
	reset_health()
	level_start_time = Time.get_ticks_msec() / 1000.0


## 完成当前关卡
func complete_level() -> void:
	# 更新最高分
	if current_score > high_score:
		high_score = current_score
		_save_high_score()

	level_completed.emit(current_level, current_score)

# endregion

# ===========================================
# region 存档管理（最高分）
# ===========================================

## 从文件加载最高分
	_save_high_score()

	level_completed.emit(current_level, current_score)

# endregion

# ===========================================
# region 存档管理（最高分）
# ===========================================

## 从文件加载最高分
func _load_high_score() -> void:
	if not FileAccess.file_exists(GameConstants.SAVE_FILE_PATH):
		high_score = 0
		return

	var file: FileAccess = FileAccess.open(
		GameConstants.SAVE_FILE_PATH, FileAccess.READ
	)
	if file == null:
		high_score = 0
		return

	var data: Dictionary = JSON.parse_string(file.get_as_text())
	file.close()

	if data != null and data.has("high_score"):
		high_score = data["high_score"]


## 保存最高分到文件
func _save_high_score() -> void:
	var data: Dictionary = {
		"high_score": high_score
	}

	var file: FileAccess = FileAccess.open(
		GameConstants.SAVE_FILE_PATH, FileAccess.WRITE
	)
	if file == null:
		print("[GameManager] 错误：无法写入存档文件")
		return

	file.store_string(JSON.stringify(data, "\t"))
	file.close()
	print("[GameManager] 最高分已保存：%d" % high_score)

# endregion
