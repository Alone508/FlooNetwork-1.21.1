# Reset state
execute store result entity @s ArmorItems[3].components."minecraft:custom_data".tmp2 int 1 run scoreboard players set @s tmp2 1
execute store result entity @s ArmorItems[3].components."minecraft:custom_data".tmp3 int 1 run scoreboard players set @s tmp3 0
# Reset visual
execute store result entity @s ArmorItems[3].components."minecraft:damage" int 1 run scoreboard players set @s tmp 14

# Set new session ID
execute store result entity @s ArmorItems[3].components."minecraft:custom_data".sessionID int 1 run scoreboard players operation @s sessionID = global sessionID

# Reset blocks 
execute at @s run setblock ~ 1 ~ minecraft:redstone_block
execute at @s run setblock ~ 2 ~ minecraft:quartz_block
