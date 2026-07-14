# ============================================================
# scripts/constants.gd — 全局游戏常量
# ============================================================
# 作用：所有在多个脚本中使用的"魔术数字"都在这里定义
# 用法：在其他脚本中通过 GameConstants.JUMP_VELOCITY 访问
# 原则：逻辑代码中绝对不出现裸数字
# ============================================================

class_name GameConstants

# ===========================================
# region 物理参数
# ===========================================

## 重力加速度（像素/秒²）
## 980 是常见横版平台游戏的舒适值（地球重力感）
const GRAVITY: float = 980.0

## 跳跃初始速度（负数 = 向上）
## -450 配合 GRAVITY=980，跳跃高度约为 103px
## 公式：h = v² / (2g) = 450² / (2×980) ≈ 103px
## 如果关卡平台高度超过 103px，需要增大这个值
const JUMP_VELOCITY: float = -450.0

## 最大下落速度（像素/秒）
## 防止角色无限加速下落，600 是常用值
const MAX_FALL_SPEED: float = 600.0

## 角色水平移动速度（像素/秒）
## 自动奔跑模式下这个值决定关卡通过速度
const MOVE_SPEED: float = 300.0

# endregion

# ===========================================
# region 游戏数值参数
# ===========================================

## 玩家最大生命值
const MAX_HEALTH: int = 3

## 每枚金币的分值
const COIN_SCORE: int = 10

## 受到一次伤害扣除的生命值
const DAMAGE_AMOUNT: int = 1

## 受到伤害后的无敌时间（秒）
## 防止一次碰到多个敌人瞬间死亡
const INVINCIBILITY_TIME: float = 1.5

# endregion

# ===========================================
# region 碰撞层定义
# ===========================================
# Godot 的 Layer/Mask 使用位掩码，值必须是 2 的幂
# Layer 1 = 2⁰, Layer 2 = 2¹, Layer 3 = 2², ...
# 各类型之间不能重叠，所以要严格按 2 的幂分配
# ===========================================

## 玩家所在层
const LAYER_PLAYER: int = 1       # 2⁰ = 1

## 地面/平台所在层
const LAYER_GROUND: int = 2       # 2¹ = 2

## 障碍物所在层（尖刺、飞行敌人、移动锤子共用）
const LAYER_HAZARD: int = 4       # 2² = 4

## 金币所在层
const LAYER_COIN: int = 8         # 2³ = 8

## 终点检测区所在层
const LAYER_GOAL: int = 16        # 2⁴ = 16

## 悬崖坠落检测区所在层
const LAYER_DEATH_ZONE: int = 32  # 2⁵ = 32

# endregion

# ===========================================
# region 关卡配置
# ===========================================

## 总关卡数
const TOTAL_LEVELS: int = 5

## 关卡时间限制（秒），超过这个时间也算通关失败
const LEVEL_TIME_LIMIT: float = 180.0

## 每关金币总数（用于星级评定）
const LEVEL_COIN_TOTALS: Array = [20, 25, 30, 30, 35]

# endregion

# ===========================================
# region 文件路径
# ===========================================

## 最高分存档文件路径
## user:// 是 Godot 提供的用户数据目录（平台无关）
const SAVE_FILE_PATH: String = "user://save_data.json"

## 关卡场景路径模板
## 使用时：LEVEL_PATH_TEMPLATE % level_num → "res://levels/level_1.tscn"
const LEVEL_PATH_TEMPLATE: String = "res://levels/level_%d.tscn"

# endregion

# ===========================================
# region 场景路径（方便场景切换）
# ===========================================

const MAIN_MENU_PATH: String = "res://scenes/main_menu.tscn"
const GAME_PATH: String = "res://scenes/game.tscn"
const GAME_OVER_PATH: String = "res://scenes/game_over.tscn"
const VICTORY_PATH: String = "res://scenes/victory.tscn"
const PAUSE_MENU_PATH: String = "res://scenes/pause_menu.tscn"

# endregion

# ===========================================
# region UI 配置
# ===========================================

## 默认字体大小
const FONT_SIZE_DEFAULT: int = 24
const FONT_SIZE_TITLE: int = 48
const FONT_SIZE_LARGE: int = 36
const FONT_SIZE_SMALL: int = 16

## HUD 顶栏高度
const HUD_TOP_BAR_HEIGHT: int = 40

# endregion
