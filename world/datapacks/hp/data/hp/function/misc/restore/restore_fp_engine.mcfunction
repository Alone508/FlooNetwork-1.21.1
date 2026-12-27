# Fix the ID for path following NPC'score
execute store result score @s fpNPCID run data get entity @s ArmorItems[3].components."minecraft:custom_data".fpNPCID 1
execute store result score @s npcPhase run data get entity @s ArmorItems[3].components."minecraft:custom_data".npcPhase 1
execute store result score @s PathID run data get entity @s ArmorItems[3].components."minecraft:custom_data".PathID 1
execute store result score @s targetPathPoint run data get entity @s ArmorItems[3].components."minecraft:custom_data".targetPathPoint 1

execute store result score @s PathPointTargetX run data get entity @s ArmorItems[3].components."minecraft:custom_data".PathPointTargetX 1
execute store result score @s PathPointTargetZ run data get entity @s ArmorItems[3].components."minecraft:custom_data".PathPointTargetZ 1

execute store result score @s lerp1Current run data get entity @s ArmorItems[3].components."minecraft:custom_data".lerp1Current 1
execute store result score @s lerp1End run data get entity @s ArmorItems[3].components."minecraft:custom_data".lerp1End 1
execute store result score @s lerp1Increment run data get entity @s ArmorItems[3].components."minecraft:custom_data".lerp1Increment 1
execute store result score @s lerp1Start run data get entity @s ArmorItems[3].components."minecraft:custom_data".lerp1Start 1
execute store result score @s lerp1Time run data get entity @s ArmorItems[3].components."minecraft:custom_data".lerp1Time 1

execute store result score @s lerp2Current run data get entity @s ArmorItems[3].components."minecraft:custom_data".lerp2Current 1
execute store result score @s lerp2End run data get entity @s ArmorItems[3].components."minecraft:custom_data".lerp2End 1
execute store result score @s lerp2Increment run data get entity @s ArmorItems[3].components."minecraft:custom_data".lerp2Increment 1
execute store result score @s lerp2Start run data get entity @s ArmorItems[3].components."minecraft:custom_data".lerp2Start 1
execute store result score @s lerp2Time run data get entity @s ArmorItems[3].components."minecraft:custom_data".lerp2Time 1

execute store result score @s lerp3Current run data get entity @s ArmorItems[3].components."minecraft:custom_data".lerp3Current 1
execute store result score @s lerp3End run data get entity @s ArmorItems[3].components."minecraft:custom_data".lerp3End 1
execute store result score @s lerp3Increment run data get entity @s ArmorItems[3].components."minecraft:custom_data".lerp3Increment 1
execute store result score @s lerp3Start run data get entity @s ArmorItems[3].components."minecraft:custom_data".lerp3Start 1
execute store result score @s lerp3Time run data get entity @s ArmorItems[3].components."minecraft:custom_data".lerp3Time 1

execute store result score @s idle run data get entity @s ArmorItems[3].components."minecraft:custom_data".idle 1
