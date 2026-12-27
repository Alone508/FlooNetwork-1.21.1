# As far as I can tell there is a bug in Minecraft, which prohibits me from executing this as the entity it self (Hagrid). - If I do this I have to relog to see the legs change. Instead I execute it as the fpEngine when Hagrid is walking.

tp @s ~ ~ ~ ~ 0
execute as @e[tag=hagrid,tag=hagridLayer3,limit=1,sort=nearest,distance=..30] run tp @s ~ ~0.75 ~

execute store result score @s movX run data get entity @s Motion[0] 1000
execute store result score @s movZ run data get entity @s Motion[2] 1000

tag @s remove still
execute as @s[scores={movX=-10..10,movZ=-10..10}] run tag @s add still


# Moving legs
execute as @s[tag=!still] run item replace entity @s weapon.mainhand with minecraft:stone_shovel[minecraft:damage=75,minecraft:unbreakable={}]
execute as @s[tag=!still] run item replace entity @s weapon.offhand with minecraft:stone_shovel[minecraft:damage=77,minecraft:unbreakable={}]
item replace entity @e[tag=hagrid,tag=hagridLayer1,limit=1,sort=nearest,distance=..30] weapon.mainhand with minecraft:air
item replace entity @e[tag=hagrid,tag=hagridLayer1,limit=1,sort=nearest,distance=..30] weapon.offhand with minecraft:air

# Legs still
execute as @s[tag=still] run item replace entity @e[tag=hagrid,tag=hagridLayer2,limit=1,sort=nearest,distance=..30] weapon.mainhand with minecraft:stone_shovel[minecraft:damage=74,minecraft:unbreakable={}]
execute as @s[tag=still] run item replace entity @e[tag=hagrid,tag=hagridLayer2,limit=1,sort=nearest,distance=..30] weapon.offhand with minecraft:stone_shovel[minecraft:damage=76,minecraft:unbreakable={}]
execute as @s[tag=!still] run item replace entity @e[tag=hagrid,tag=hagridLayer1,limit=1,sort=nearest,distance=..30] weapon.mainhand with minecraft:air
execute as @s[tag=!still] run item replace entity @e[tag=hagrid,tag=hagridLayer1,limit=1,sort=nearest,distance=..30] weapon.offhand with minecraft:air
