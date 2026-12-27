# Get potion duration - Can't be a timer since you might run on a lower tickrate if your computer is struggling.
scoreboard players set @s tmp 0
scoreboard players set @s strengthTime 0


execute if data entity @s active_effects[{id:"minecraft:strength"}] store result score @s strengthTime run data get entity @s active_effects[{id:"minecraft:strength"}].duration


















execute as @s[scores={strengthTime=0},tag=usingStrengthPotion] run tag @s remove usingStrengthPotion
