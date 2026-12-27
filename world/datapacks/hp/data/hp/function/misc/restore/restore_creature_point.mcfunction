# Creature point
execute store result score @s nestID run data get entity @s ArmorItems[3].components."minecraft:custom_data".nestID 1
execute store result score @s spawnDelay run data get entity @s ArmorItems[3].components."minecraft:custom_data".spawnDelay 1
execute store result score @s spawnCount run data get entity @s ArmorItems[3].components."minecraft:custom_data".spawnCount 1
execute store result score @s nestType run data get entity @s ArmorItems[3].components."minecraft:custom_data".nestType 1
execute store result score @s maxCreatureCount run data get entity @s ArmorItems[3].components."minecraft:custom_data".maxCreatureCount 1
execute store result score @s timeSinceSpawn run data get entity @s ArmorItems[3].components."minecraft:custom_data".timeSinceSpawn 1
