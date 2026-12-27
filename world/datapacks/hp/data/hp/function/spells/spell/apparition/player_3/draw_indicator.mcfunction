# Gradually switch between valid and invalid indicator
execute as @s[tag=!isApparating,scores={appirationMarker=1..2}] run data merge entity 0-0-10-0-3 {ArmorItems:[{},{},{},{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":28,"minecraft:unbreakable":{}}}]}
execute as @s[tag=!isApparating,scores={appirationMarker=3..4}] run data merge entity 0-0-10-0-3 {ArmorItems:[{},{},{},{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":26,"minecraft:unbreakable":{}}}]}
execute as @s[tag=!isApparating,scores={appirationMarker=5..6}] run data merge entity 0-0-10-0-3 {ArmorItems:[{},{},{},{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":25,"minecraft:unbreakable":{}}}]}
execute as @s[tag=!isApparating,scores={appirationMarker=7..8}] run data merge entity 0-0-10-0-3 {ArmorItems:[{},{},{},{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":24,"minecraft:unbreakable":{}}}]}
execute as @s[tag=!isApparating,scores={appirationMarker=9..10}] run data merge entity 0-0-10-0-3 {ArmorItems:[{},{},{},{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":23,"minecraft:unbreakable":{}}}]}
execute as @s[tag=!isApparating,scores={appirationMarker=1..2}] run data merge entity 0-0-10-0-3 {HandItems:[{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":27,"minecraft:unbreakable":{}}},{}]}
execute as @s[tag=!isApparating,scores={appirationMarker=3..10}] run data merge entity 0-0-10-0-3 {HandItems:[{id:"minecraft:golden_hoe",count:1,components:{"minecraft:damage":32,"minecraft:unbreakable":{}}},{}]}
data merge entity 0-0-10-0-3 {Fire:1000000}
