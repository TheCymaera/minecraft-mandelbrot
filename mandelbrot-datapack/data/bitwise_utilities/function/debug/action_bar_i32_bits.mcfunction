# Prints an i32 as a binary string
# Inputs (score): print_i32_input bitwise_utilities

scoreboard players operation i32_to_bits__input bitwise_utilities = print_i32_bits_input bitwise_utilities
function bitwise_utilities:i32_to_bits

data merge storage bitwise_utilities:bit_colors {\
	bit31: "dark_gray",\
	bit30: "dark_gray",\
	bit29: "dark_gray",\
	bit28: "dark_gray",\
	bit27: "dark_gray",\
	bit26: "dark_gray",\
	bit25: "dark_gray",\
	bit24: "dark_gray",\
	bit23: "dark_gray",\
	bit22: "dark_gray",\
	bit21: "dark_gray",\
	bit20: "dark_gray",\
	bit19: "dark_gray",\
	bit18: "dark_gray",\
	bit17: "dark_gray",\
	bit16: "dark_gray",\
	bit15: "dark_gray",\
	bit14: "dark_gray",\
	bit13: "dark_gray",\
	bit12: "dark_gray",\
	bit11: "dark_gray",\
	bit10: "dark_gray",\
	bit9: "dark_gray",\
	bit8: "dark_gray",\
	bit7: "dark_gray",\
	bit6: "dark_gray",\
	bit5: "dark_gray",\
	bit4: "dark_gray",\
	bit3: "dark_gray",\
	bit2: "dark_gray",\
	bit1: "dark_gray",\
	bit0: "dark_gray",\
}

execute if score i32_to_bits__output31 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit31 set value "gold"
execute if score i32_to_bits__output30 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit30 set value "gold"
execute if score i32_to_bits__output29 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit29 set value "gold"
execute if score i32_to_bits__output28 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit28 set value "gold"
execute if score i32_to_bits__output27 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit27 set value "gold"
execute if score i32_to_bits__output26 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit26 set value "gold"
execute if score i32_to_bits__output25 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit25 set value "gold"
execute if score i32_to_bits__output24 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit24 set value "gold"
execute if score i32_to_bits__output23 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit23 set value "gold"
execute if score i32_to_bits__output22 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit22 set value "gold"
execute if score i32_to_bits__output21 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit21 set value "gold"
execute if score i32_to_bits__output20 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit20 set value "gold"
execute if score i32_to_bits__output19 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit19 set value "gold"
execute if score i32_to_bits__output18 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit18 set value "gold"
execute if score i32_to_bits__output17 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit17 set value "gold"
execute if score i32_to_bits__output16 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit16 set value "gold"
execute if score i32_to_bits__output15 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit15 set value "gold"
execute if score i32_to_bits__output14 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit14 set value "gold"
execute if score i32_to_bits__output13 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit13 set value "gold"
execute if score i32_to_bits__output12 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit12 set value "gold"
execute if score i32_to_bits__output11 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit11 set value "gold"
execute if score i32_to_bits__output10 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit10 set value "gold"
execute if score i32_to_bits__output9 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit9 set value "gold"
execute if score i32_to_bits__output8 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit8 set value "gold"
execute if score i32_to_bits__output7 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit7 set value "gold"
execute if score i32_to_bits__output6 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit6 set value "gold"
execute if score i32_to_bits__output5 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit5 set value "gold"
execute if score i32_to_bits__output4 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit4 set value "gold"
execute if score i32_to_bits__output3 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit3 set value "gold"
execute if score i32_to_bits__output2 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit2 set value "gold"
execute if score i32_to_bits__output1 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit1 set value "gold"
execute if score i32_to_bits__output0 bitwise_utilities matches 1 run data modify storage bitwise_utilities:bit_colors bit0 set value "gold"

function bitwise_utilities:zzz_internal/action_bar_i32_bits with storage bitwise_utilities:bit_colors