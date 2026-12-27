execute at @s[tag=!underwaterBarrier] run fill ^1 ^ ^ ^-1 ^2 ^ minecraft:barrier replace minecraft:air
execute at @s[tag=underwaterBarrier] run fill ^1 ^ ^ ^-1 ^2 ^ minecraft:birch_slab[type=top,waterlogged=true] replace minecraft:water
execute at @s run data merge entity @s {Marker:0b,ArmorItems:[{},{},{},{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":47,"minecraft:unbreakable":{}}}]}
execute store result entity @s ArmorItems[3].components."minecraft:custom_data".sessionID int 1 run scoreboard players operation @s sessionID = global sessionID
tag @s remove explodedBlockade
