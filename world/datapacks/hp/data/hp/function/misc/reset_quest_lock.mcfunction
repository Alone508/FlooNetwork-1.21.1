# Determine Item being reset
data merge entity @s {Glowing:0b,ArmorItems:[{},{},{},{id:"minecraft:diamond_sword",count:1,components:{"minecraft:damage":1331,"minecraft:unbreakable":{}}}]}
execute store result entity @s ArmorItems[3].components."minecraft:custom_data".sessionID int 1 run scoreboard players operation @s sessionID = global sessionID
