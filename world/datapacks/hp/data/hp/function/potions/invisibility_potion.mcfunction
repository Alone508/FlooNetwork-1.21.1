# Get potion duration - Can't be a timer since you might run on a lower tickrate if your computer is struggling.
scoreboard players set @s tmp 0
scoreboard players set @s invisibilityTime 0

effect give @s minecraft:slowness 10 1 true


execute if data entity @s active_effects[{id:"minecraft:invisibility"}] store result score @s invisibilityTime run data get entity @s active_effects[{id:"minecraft:invisibility"}].duration


















execute as @s[scores={invisibilityTime=0},tag=usingInvisibilityPotion] run scoreboard players set @s invisCapeAnim 1
execute as @s[scores={invisibilityTime=0},tag=usingInvisibilityPotion] run tag @s add exitInvisCape
execute as @s[scores={invisibilityTime=0},tag=usingInvisibilityPotion] run tag @s remove playerIsInvisible
execute as @s[scores={invisibilityTime=0},tag=usingInvisibilityPotion] run tag @s remove usingInvisibilityPotion
