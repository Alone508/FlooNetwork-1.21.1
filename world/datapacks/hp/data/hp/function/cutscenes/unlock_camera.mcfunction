# Only pre-fix cutscenes used an actual levitation effect.
effect clear @s[tag=hasCutsceneLevitate,tag=!hpCutsceneLocked,tag=!hasResetPointLevitate] minecraft:levitation
execute if entity @s[tag=hpCutsceneLocked] run attribute @s minecraft:generic.gravity modifier remove hp:cutscene_lock
execute if entity @s[tag=hpCutsceneLocked] run attribute @s minecraft:generic.jump_strength modifier remove hp:cutscene_lock
tag @s[tag=!inCutScene] remove cutsceneLevitate
tag @s remove hpCutsceneLocked
tag @s remove hpCutsceneHeld
tag @s remove hasCutsceneLevitate
tag @s[tag=!hpUiHeld,tag=!hasResetPointLevitate] remove isLevitating
