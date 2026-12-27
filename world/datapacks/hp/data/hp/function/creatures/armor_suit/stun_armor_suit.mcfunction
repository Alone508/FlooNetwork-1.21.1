tag @s add isStunned
data merge entity @s {NoAI:1b,ArmorItems:[{},{},{},{id:"minecraft:golden_hoe",count:1,components:{"minecraft:damage":32,"minecraft:unbreakable":{}}}],HandItems:[{},{}]}
execute store result entity @s ArmorItems[3].components."minecraft:custom_data".nestID int 1 run scoreboard players get @s nestID
execute store result entity @s ArmorItems[3].components."minecraft:custom_data".questID int 1 run scoreboard players get @s questID
execute store result entity @s ArmorItems[3].components."minecraft:custom_data".waveID int 1 run scoreboard players get @s waveID
execute store result entity @s ArmorItems[3].components."minecraft:custom_data".questSession int 1 run scoreboard players get @s questSession
execute store result entity @s ArmorItems[3].components."minecraft:custom_data".sessionID int 1 run scoreboard players get @s sessionID
scoreboard players set @s veraVertoStun 200
execute at @s run function hp:creatures/armor_suit/summon_stunned_armor_suit
