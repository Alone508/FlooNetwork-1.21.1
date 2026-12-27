# Set stars
summon area_effect_cloud ~ ~ ~ {Radius:0.0f,Duration:1000,Particle:{type:"minecraft:block",block_state:{Name:"minecraft:air"}},Tags:[chunkLoader]}
execute as @e[tag=chunkLoader,limit=1,sort=nearest] at @s run spreadplayers 840 39 1 1 false @s
execute as @e[tag=chunkLoader,limit=1,sort=nearest] at @s run spreadplayers 840 24 1 1 false @s
execute as @e[tag=chunkLoader,limit=1,sort=nearest] at @s run spreadplayers 760 24 1 1 false @s
execute as @e[tag=chunkLoader,limit=1,sort=nearest] at @s run spreadplayers 760 40 1 1 false @s
summon minecraft:armor_stand 754.50 54.00 44.50 {Marker:1b,NoGravity:1b,HurtByTimestamp:0,attributes:[{id:"minecraft:generic.max_health",base:20.0d},{id:"minecraft:generic.knockback_resistance",base:0.0d},{id:"minecraft:generic.movement_speed",base:0.699999988079071d},{id:"minecraft:generic.armor",base:0.0d},{id:"minecraft:generic.armor_toughness",base:0.0d}],Invulnerable:1b,FallFlying:0b,ShowArms:0b,PortalCooldown:0,AbsorptionAmount:0.0f,FallDistance:0.0f,DisabledSlots:0,DeathTime:0s,Pose:{},Invisible:1b,Tags:["herbologyStar","star","editInteractable","glowable","restorable"],Motion:[0.0d,0.0d,0.0d],Small:0b,Health:20.0f,Air:300s,OnGround:1b,Glowing:0b,Rotation:[142.0f,0.0f],HandItems:[{},{}],Fire:0s,ArmorItems:[{},{},{},{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":39,"minecraft:unbreakable":{}}}],NoBasePlate:0b,HurtTime:0s}
summon minecraft:armor_stand 834.50 48.00 44.50 {Marker:1b,NoGravity:1b,HurtByTimestamp:0,attributes:[{id:"minecraft:generic.max_health",base:20.0d},{id:"minecraft:generic.knockback_resistance",base:0.0d},{id:"minecraft:generic.movement_speed",base:0.699999988079071d},{id:"minecraft:generic.armor",base:0.0d},{id:"minecraft:generic.armor_toughness",base:0.0d}],Invulnerable:1b,FallFlying:0b,ShowArms:0b,PortalCooldown:0,AbsorptionAmount:0.0f,FallDistance:0.0f,DisabledSlots:0,DeathTime:0s,Pose:{},Invisible:1b,Tags:["herbologyStar","star","editInteractable","glowable","restorable"],Motion:[0.0d,0.0d,0.0d],Small:0b,Health:20.0f,Air:300s,OnGround:1b,Glowing:0b,Rotation:[-24.0f,0.0f],HandItems:[{},{}],Fire:0s,ArmorItems:[{},{},{},{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":39,"minecraft:unbreakable":{}}}],NoBasePlate:0b,HurtTime:0s}
summon minecraft:armor_stand 836.50 53.00 27.50 {Marker:1b,NoGravity:1b,HurtByTimestamp:0,attributes:[{id:"minecraft:generic.max_health",base:20.0d},{id:"minecraft:generic.knockback_resistance",base:0.0d},{id:"minecraft:generic.movement_speed",base:0.699999988079071d},{id:"minecraft:generic.armor",base:0.0d},{id:"minecraft:generic.armor_toughness",base:0.0d}],Invulnerable:1b,FallFlying:0b,ShowArms:0b,PortalCooldown:0,AbsorptionAmount:0.0f,FallDistance:0.0f,DisabledSlots:0,DeathTime:0s,Pose:{},Invisible:1b,Tags:["herbologyStar","star","editInteractable","glowable","restorable"],Motion:[0.0d,0.0d,0.0d],Small:0b,Health:20.0f,Air:300s,OnGround:1b,Glowing:0b,Rotation:[116.0f,0.0f],HandItems:[{},{}],Fire:0s,ArmorItems:[{},{},{},{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":39,"minecraft:unbreakable":{}}}],NoBasePlate:0b,HurtTime:0s}
summon minecraft:armor_stand 761.50 59.00 28.50 {Marker:1b,NoGravity:1b,HurtByTimestamp:0,attributes:[{id:"minecraft:generic.max_health",base:20.0d},{id:"minecraft:generic.knockback_resistance",base:0.0d},{id:"minecraft:generic.movement_speed",base:0.699999988079071d},{id:"minecraft:generic.armor",base:0.0d},{id:"minecraft:generic.armor_toughness",base:0.0d}],Invulnerable:1b,FallFlying:0b,ShowArms:0b,PortalCooldown:0,AbsorptionAmount:0.0f,FallDistance:0.0f,DisabledSlots:0,DeathTime:0s,Pose:{},Invisible:1b,Tags:["herbologyStar","star","editInteractable","glowable","restorable"],Motion:[0.0d,0.0d,0.0d],Small:0b,Health:20.0f,Air:300s,OnGround:1b,Glowing:0b,Rotation:[-52.0f,0.0f],HandItems:[{},{}],Fire:0s,ArmorItems:[{},{},{},{id:"minecraft:wooden_sword",count:1,components:{"minecraft:damage":39,"minecraft:unbreakable":{}}}],NoBasePlate:0b,HurtTime:0s}

# Fix door also
execute as @e[tag=chunkLoader,limit=1,sort=nearest] at @s run spreadplayers 824 40 1 1 false @s
fill 820 59 44 820 61 44 air
fill 821 59 45 821 61 45 minecraft:blue_stained_glass_pane[east=false,north=false,south=false,waterlogged=false,west=true]
fill 821 59 43 821 61 43 minecraft:blue_stained_glass_pane[east=false,north=false,south=false,waterlogged=false,west=true]

# Set toads trigger
scoreboard players set herbologyHasTriggeredToads global 0
scoreboard players set collectedHerbologyStars sharedQuests 0

kill @e[tag=chunkLoader]

scoreboard players set herbologyStarsSetup global 1
