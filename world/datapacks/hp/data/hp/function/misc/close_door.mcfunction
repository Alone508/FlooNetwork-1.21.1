setblock ~ ~1 ~ minecraft:barrier

execute as @s[scores={toolType=0},tag=south] run setblock ~ ~ ~ minecraft:soul_campfire[facing=east,lit=false,signal_fire=false,waterlogged=false]
execute as @s[scores={toolType=0},tag=east] run setblock ~ ~ ~ minecraft:soul_campfire[facing=west,lit=false,signal_fire=false,waterlogged=false]
execute as @s[scores={toolType=0},tag=north] run setblock ~ ~ ~ minecraft:soul_campfire[facing=south,lit=false,signal_fire=false,waterlogged=false]
execute as @s[scores={toolType=0},tag=west] run setblock ~ ~ ~ minecraft:soul_campfire[facing=north,lit=false,signal_fire=false,waterlogged=false]

execute as @s[scores={toolType=1},tag=south] run setblock ~ ~ ~ minecraft:piston_head[facing=north,short=true,type=normal]
execute as @s[scores={toolType=1},tag=east] run setblock ~ ~ ~ minecraft:piston_head[facing=west,short=true,type=normal]
execute as @s[scores={toolType=1},tag=north] run setblock ~ ~ ~ minecraft:piston_head[facing=south,short=true,type=normal]
execute as @s[scores={toolType=1},tag=west] run setblock ~ ~ ~ minecraft:piston_head[facing=east,short=true,type=normal]

execute as @s[scores={toolType=2},tag=south] run setblock ~ ~ ~ minecraft:campfire[facing=east,lit=false,signal_fire=false,waterlogged=false]
execute as @s[scores={toolType=2},tag=east] run setblock ~ ~ ~ minecraft:campfire[facing=west,lit=false,signal_fire=false,waterlogged=false]
execute as @s[scores={toolType=2},tag=north] run setblock ~ ~ ~ minecraft:campfire[facing=north,lit=false,signal_fire=false,waterlogged=false]
execute as @s[scores={toolType=2},tag=west] run setblock ~ ~ ~ minecraft:campfire[facing=south,lit=false,signal_fire=false,waterlogged=false]

execute as @s[scores={toolType=3},tag=south] run setblock ~ ~ ~ minecraft:piston_head[facing=north,short=true,type=sticky]
execute as @s[scores={toolType=3},tag=east] run setblock ~ ~ ~ minecraft:piston_head[facing=west,short=true,type=sticky]
execute as @s[scores={toolType=3},tag=north] run setblock ~ ~ ~ minecraft:piston_head[facing=south,short=true,type=sticky]
execute as @s[scores={toolType=3},tag=west] run setblock ~ ~ ~ minecraft:piston_head[facing=east,short=true,type=sticky]

execute store result entity @s ArmorItems[3].components."minecraft:custom_data".sessionID int 1 run scoreboard players operation @s sessionID = global sessionID

tag @s add locked
tag @s add interactable
data merge entity @s[tag=alohomora_door] {HandItems:[{id:"minecraft:gold_nugget",count:1},{id:"minecraft:gold_nugget",count:1}]}
data merge entity @s[tag=keyLockedDoor] {HandItems:[{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":43,"minecraft:unbreakable":{}}},{}]}
data merge entity @s[tag=riddleLockedDoor] {HandItems:[{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":4,"minecraft:unbreakable":{}}},{}]}

execute store result entity @s ArmorItems[3].components."minecraft:damage" int 1 run scoreboard players set tmp tmp 50
