# Reset
execute store result entity @s Pos[0] double 0.001 run data get entity @s ArmorItems[3].components."minecraft:custom_data".posX 1
execute store result entity @s Pos[1] double 0.001 run data get entity @s ArmorItems[3].components."minecraft:custom_data".posY 1
execute store result entity @s Pos[2] double 0.001 run data get entity @s ArmorItems[3].components."minecraft:custom_data".posZ 1
# execute at @s run tp @s ~.5 ~.75 ~.5
execute store result entity @s ArmorItems[3].components."minecraft:custom_data".Unbreakable int 1 run scoreboard players set @s tmp 1
execute store result entity @s ArmorItems[3].components."minecraft:damage" int 1 run scoreboard players set @s tmp 32

scoreboard players set @s idle 0
scoreboard players set @s animTest 0

tag @s remove reset
