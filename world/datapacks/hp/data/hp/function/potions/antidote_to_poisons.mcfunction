effect clear @s minecraft:poison

# Get potion duration - Can't be a timer since you might run on a lower tickrate if your computer is struggling.
scoreboard players set @s tmp 0
scoreboard players set @s antidoteTime 0


execute if data entity @s active_effects[{id:"minecraft:luck"}] store result score @s antidoteTime run data get entity @s active_effects[{id:"minecraft:luck"}].duration


















execute as @s[scores={antidoteTime=0},tag=usingAntidotePotion] run tag @s remove usingAntidotePotion
