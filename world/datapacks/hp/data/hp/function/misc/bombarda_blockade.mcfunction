execute at @s[tag=!underwaterBarrier] run fill ^1 ^ ^ ^-1 ^2 ^ minecraft:air replace minecraft:barrier
execute at @s[tag=underwaterBarrier] run fill ^1 ^ ^ ^-1 ^2 ^ minecraft:water replace minecraft:birch_slab[type=top,waterlogged=true]
execute at @s run particle minecraft:block{block_state:"minecraft:oak_planks"} ^ ^1 ^ 0.5 0.5 0.5 2 200 force
execute at @s run data merge entity @s {Marker:1b,ArmorItems:[{},{},{},{id:"minecraft:golden_hoe",count:1,components:{"minecraft:damage":32,"minecraft:unbreakable":{}}}]}
tag @s add explodedBlockade
