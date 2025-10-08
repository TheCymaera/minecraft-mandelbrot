# Decomposes a 32-bit integer into its component bits
# Input (score): i32_to_bits__input bitwise_utilities
# Output (score): i32_to_bits__output[0-31] bitwise_utilities

# ======================================

# We can use n % 2 to isolate the least significant bit,
# then right shift the input to process the next bit.

# We can simulate a right shift by dividing by 2.

# ======================================

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities = i32_to_bits__input bitwise_utilities

# Code generator:
#let string = ""
#for (let i = 0; i < 32; i++) string += `scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
#scoreboard players operation i32_to_bits__output${i} bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
#scoreboard players operation i32_to_bits__output${i} bitwise_utilities %= c_2 bitwise_utilities`

scoreboard players operation i32_to_bits__output0 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output0 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output1 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output1 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output2 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output2 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output3 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output3 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output4 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output4 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output5 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output5 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output6 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output6 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output7 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output7 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output8 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output8 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output9 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output9 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output10 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output10 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output11 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output11 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output12 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output12 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output13 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output13 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output14 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output14 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output15 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output15 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output16 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output16 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output17 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output17 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output18 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output18 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output19 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output19 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output20 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output20 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output21 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output21 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output22 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output22 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output23 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output23 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output24 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output24 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output25 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output25 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output26 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output26 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output27 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output27 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output28 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output28 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output29 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output29 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output30 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output30 bitwise_utilities %= c_2 bitwise_utilities

scoreboard players operation _i32_to_bits__intermediary bitwise_utilities /= c_2 bitwise_utilities
scoreboard players operation i32_to_bits__output31 bitwise_utilities = _i32_to_bits__intermediary bitwise_utilities
scoreboard players operation i32_to_bits__output31 bitwise_utilities %= c_2 bitwise_utilities

