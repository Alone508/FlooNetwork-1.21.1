execute at @s if score global Random matches 1..5 run summon armor_stand ~ ~ ~ {CustomName:"{\"text\":\"Small Spiderˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈ\",\"color\":\"dark_gray\"}",Team:"NPC",Invulnerable:1b,Small:1b,Invisible:1b,Tags:["interactable","glowable","restorable","chest","removeContainerIfEmpty","creatureDrop","isDroppedItem","creatureDropIsBeingSpawned","doNotCheckHover"],ArmorItems:[{},{},{},{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":59,"minecraft:unbreakable":{},"minecraft:custom_data":{invItem.AcromantulaVenom.count:1,invItem.Eyeball.count:3}}}]}
execute at @s if score global Random matches 6..10 run summon armor_stand ~ ~ ~ {CustomName:"{\"text\":\"Small Spiderˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈ\",\"color\":\"dark_gray\"}",Team:"NPC",Invulnerable:1b,Small:1b,Invisible:1b,Tags:["interactable","glowable","restorable","chest","removeContainerIfEmpty","creatureDrop","isDroppedItem","creatureDropIsBeingSpawned","doNotCheckHover"],ArmorItems:[{},{},{},{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":59,"minecraft:unbreakable":{},"minecraft:custom_data":{invItem.AcromantulaVenom.count:1,invItem.BlackPowder.count:1,invItem.Eyeball.count:1}}}]}
execute at @s if score global Random matches 11..15 run summon armor_stand ~ ~ ~ {CustomName:"{\"text\":\"Small Spiderˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈ\",\"color\":\"dark_gray\"}",Team:"NPC",Invulnerable:1b,Small:1b,Invisible:1b,Tags:["interactable","glowable","restorable","chest","removeContainerIfEmpty","creatureDrop","isDroppedItem","creatureDropIsBeingSpawned","doNotCheckHover"],ArmorItems:[{},{},{},{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":59,"minecraft:unbreakable":{},"minecraft:custom_data":{invItem.String.count:2,invItem.BlackPowder.count:2}}}]}
execute at @s if score global Random matches 16..20 run summon armor_stand ~ ~ ~ {CustomName:"{\"text\":\"Small Spiderˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈˈ\",\"color\":\"dark_gray\"}",Team:"NPC",Invulnerable:1b,Small:1b,Invisible:1b,Tags:["interactable","glowable","restorable","chest","removeContainerIfEmpty","creatureDrop","isDroppedItem","creatureDropIsBeingSpawned","doNotCheckHover"],ArmorItems:[{},{},{},{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":59,"minecraft:unbreakable":{},"minecraft:custom_data":{iinvItem.String.count:1,invItem.AcromantulaVenom.count:1}}}]}
execute as @e[tag=creatureDropIsBeingSpawned,limit=1] store result entity @s ArmorItems[3].components."minecraft:custom_data".idle int 1 run scoreboard players set @s idle 2000
execute as @e[tag=creatureDropIsBeingSpawned,limit=1] run tag @s remove creatureDropIsBeingSpawned
function hp:misc/random_number

# Grant mana on kill
execute as @s[scores={damagedByID=1}] run scoreboard players add @p[scores={playerID=1}] manaAmount 300
execute as @s[scores={damagedByID=2}] run scoreboard players add @p[scores={playerID=2}] manaAmount 300
execute as @s[scores={damagedByID=3}] run scoreboard players add @p[scores={playerID=3}] manaAmount 300
execute as @s[scores={damagedByID=4}] run scoreboard players add @p[scores={playerID=4}] manaAmount 300

# Quest Hook
execute as @s[scores={damagedByID=1}] run scoreboard players add @p[scores={playerID=1}] smallSpidersK 1
execute as @s[scores={damagedByID=2}] run scoreboard players add @p[scores={playerID=2}] smallSpidersK 1
execute as @s[scores={damagedByID=3}] run scoreboard players add @p[scores={playerID=3}] smallSpidersK 1
execute as @s[scores={damagedByID=4}] run scoreboard players add @p[scores={playerID=4}] smallSpidersK 1

kill @s
