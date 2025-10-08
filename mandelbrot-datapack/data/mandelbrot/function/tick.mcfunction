# Add alpha (255 << 24)
scoreboard players set hex_color mandelbrot -16777216

# Add buffer values
scoreboard players add hex_color mandelbrot 4
scoreboard players add hex_color mandelbrot 1024
scoreboard players add hex_color mandelbrot 262144

# Add enabled flag
scoreboard players operation hex_color mandelbrot += BIT_FLAG_ENABLED mandelbrot

# Set keyboard inputs
execute as @a if predicate mandelbrot:left run scoreboard players operation hex_color mandelbrot += BIT_FLAG_LEFT mandelbrot
execute as @a if predicate mandelbrot:right run scoreboard players operation hex_color mandelbrot += BIT_FLAG_RIGHT mandelbrot
execute as @a if predicate mandelbrot:backward run scoreboard players operation hex_color mandelbrot += BIT_FLAG_BACKWARD mandelbrot
execute as @a if predicate mandelbrot:forward run scoreboard players operation hex_color mandelbrot += BIT_FLAG_FORWARD mandelbrot
execute as @a if predicate mandelbrot:sneak run scoreboard players operation hex_color mandelbrot += BIT_FLAG_SNEAK mandelbrot
execute as @a if predicate mandelbrot:jump run scoreboard players operation hex_color mandelbrot += BIT_FLAG_JUMP mandelbrot

# Change speed
execute if data entity @n[type=minecraft:interaction,tag=mandelbrot] interaction if entity @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{mandelbrot_change_speed:true}}}}] run scoreboard players add selected_speed mandelbrot 1
scoreboard players operation selected_speed mandelbrot %= SPEED_ID_MAX mandelbrot

# Load tool id
scoreboard players set intermediary mandelbrot 0

execute if entity @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{mandelbrot_julia_tool:true}}}}] run scoreboard players operation intermediary mandelbrot = ITEM_JULIA mandelbrot
execute if entity @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{mandelbrot_exponent_tool:true}}}}] run scoreboard players operation intermediary mandelbrot = ITEM_EXPONENT mandelbrot
execute if entity @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{mandelbrot_julia_to_exponent_tool:true}}}}] run scoreboard players operation intermediary mandelbrot = ITEM_JULIA_TO_EXPONENT mandelbrot

execute if data entity @n[type=minecraft:interaction,tag=mandelbrot] interaction if entity @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{mandelbrot_change_speed:true}}}}] if score selected_speed mandelbrot matches 0 run scoreboard players operation intermediary mandelbrot = ITEM_SPEED_1.00 mandelbrot
execute if data entity @n[type=minecraft:interaction,tag=mandelbrot] interaction if entity @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{mandelbrot_change_speed:true}}}}] if score selected_speed mandelbrot matches 1 run scoreboard players operation intermediary mandelbrot = ITEM_SPEED_0.50 mandelbrot
execute if data entity @n[type=minecraft:interaction,tag=mandelbrot] interaction if entity @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{mandelbrot_change_speed:true}}}}] if score selected_speed mandelbrot matches 2 run scoreboard players operation intermediary mandelbrot = ITEM_SPEED_0.25 mandelbrot
execute if data entity @n[type=minecraft:interaction,tag=mandelbrot] interaction if entity @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{mandelbrot_change_speed:true}}}}] if score selected_speed mandelbrot matches 3 run scoreboard players operation intermediary mandelbrot = ITEM_SPEED_0.10 mandelbrot

execute if data entity @n[type=minecraft:interaction,tag=mandelbrot] interaction if entity @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{load_mandelbrot:true}}}}] run scoreboard players operation intermediary mandelbrot = ITEM_LOAD_MANDELBROT mandelbrot
execute if data entity @n[type=minecraft:interaction,tag=mandelbrot] interaction if entity @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{load_julia:true}}}}] run scoreboard players operation intermediary mandelbrot = ITEM_LOAD_JULIA mandelbrot
execute if data entity @n[type=minecraft:interaction,tag=mandelbrot] interaction if entity @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{load_exponential:true}}}}] run scoreboard players operation intermediary mandelbrot = ITEM_LOAD_EXPONENTIAL mandelbrot

# Update interaction entity
data modify entity @n[type=minecraft:interaction,tag=mandelbrot] response set value false
execute if entity @a[nbt={SelectedItem:{components:{"minecraft:custom_data":{has_click_interaction:true}}}}] run data modify entity @n[type=minecraft:interaction,tag=mandelbrot] response set value true

# Item feedback
execute as @a at @s if score intermediary mandelbrot = ITEM_LOAD_MANDELBROT mandelbrot run playsound block.dispenser.fail block @s ~ ~ ~ 1 2
execute as @a at @s if score intermediary mandelbrot = ITEM_LOAD_MANDELBROT mandelbrot run title @s actionbar {"text":"Loaded Mandelbrot","color":"white"}

execute as @a at @s if score intermediary mandelbrot = ITEM_LOAD_JULIA mandelbrot run playsound block.dispenser.fail block @s ~ ~ ~ 1 2
execute as @a at @s if score intermediary mandelbrot = ITEM_LOAD_JULIA mandelbrot run title @s actionbar {"text":"Loaded Julia","color":"white"}

execute as @a at @s if score intermediary mandelbrot = ITEM_LOAD_EXPONENTIAL mandelbrot run playsound block.dispenser.fail block @s ~ ~ ~ 1 2
execute as @a at @s if score intermediary mandelbrot = ITEM_LOAD_EXPONENTIAL mandelbrot run title @s actionbar {"text":"Loaded Exponential","color":"white"}

execute as @a at @s if score intermediary mandelbrot = ITEM_SPEED_1.00 mandelbrot run playsound block.dispenser.fail block @s ~ ~ ~ 1 2
execute as @a at @s if score intermediary mandelbrot = ITEM_SPEED_0.50 mandelbrot run playsound block.dispenser.fail block @s ~ ~ ~ 1 1.5
execute as @a at @s if score intermediary mandelbrot = ITEM_SPEED_0.25 mandelbrot run playsound block.dispenser.fail block @s ~ ~ ~ 1 1.0
execute as @a at @s if score intermediary mandelbrot = ITEM_SPEED_0.10 mandelbrot run playsound block.dispenser.fail block @s ~ ~ ~ 1 0.5

execute as @a at @s if score intermediary mandelbrot = ITEM_SPEED_1.00 mandelbrot run title @p actionbar {"text":"Speed changed to 1.0","color":"green"}
execute as @a at @s if score intermediary mandelbrot = ITEM_SPEED_0.50 mandelbrot run title @p actionbar {"text":"Speed changed to 0.5","color":"yellow"}
execute as @a at @s if score intermediary mandelbrot = ITEM_SPEED_0.25 mandelbrot run title @p actionbar {"text":"Speed changed to 0.25","color":"#ff8400"}
execute as @a at @s if score intermediary mandelbrot = ITEM_SPEED_0.10 mandelbrot run title @p actionbar {"text":"Speed changed to 0.1","color":"red"}

# Add item id to hex color
scoreboard players operation intermediary mandelbrot *= BITSHIFT_ITEM_ID mandelbrot
scoreboard players operation hex_color mandelbrot += intermediary mandelbrot

# Update text display background color
execute as @e[type=minecraft:text_display,tag=mandelbrot] store result entity @s background int 1 run scoreboard players get hex_color mandelbrot

# Lock player position
execute at @e[type=minecraft:interaction,tag=mandelbrot] run tp @p 8 -60 28.5 0 0
attribute @p minecraft:movement_speed modifier remove mandelbrot_lock
attribute @p minecraft:jump_strength modifier remove mandelbrot_lock
attribute @p minecraft:gravity modifier remove mandelbrot_lock
execute if entity @e[tag=mandelbrot] run attribute @p minecraft:movement_speed modifier add mandelbrot_lock -1.0 add_multiplied_base
execute if entity @e[tag=mandelbrot] run attribute @p minecraft:jump_strength modifier add mandelbrot_lock -1.0 add_multiplied_base
execute if entity @e[tag=mandelbrot] run attribute @p minecraft:gravity modifier add mandelbrot_lock -1.0 add_multiplied_base

# Send debug action bar
scoreboard players operation print_i32_bits_input bitwise_utilities = hex_color mandelbrot
#execute as @a run function bitwise_utilities:debug/action_bar_i32_bits

# Reset interaction
data remove entity @n[type=minecraft:interaction,tag=mandelbrot] interaction

# Prevent players from dropping control items
execute as @e[tag=mandelbrot] at @s run tp @e[type=minecraft:item,distance=..10] @p