# Upgrade a player who saved during a pre-fix cutscene.
effect clear @s[tag=hasCutsceneLevitate,tag=!hasResetPointLevitate] minecraft:levitation
attribute @s minecraft:generic.gravity modifier add hp:cutscene_lock -1 add_multiplied_total
attribute @s minecraft:generic.jump_strength modifier add hp:cutscene_lock -1 add_multiplied_total
# Clear residual vertical motion once, keeping the current camera position and rotation.
tp @s @s
tag @s add isLevitating
tag @s add hasCutsceneLevitate
tag @s add hpCutsceneLocked
