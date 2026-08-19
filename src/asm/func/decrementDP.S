.file "decrementDP.S"
.thumb
#define DP r0
#define BASE_PTR r0
#define OFFSET r3
#define DP_PTR r1
#define DP_COST r2

DecrementDP:
push {lr}
add DP_COST, DP, #0x0
ldr BASE_PTR, =BaseMemoryAddr
ldr OFFSET, =(DuelPoints - BaseMemoryAddr)
add DP_PTR, BASE_PTR, OFFSET
ldr DP, [DP_PTR]
cmp DP, DP_COST
bls L_else
sub DP, DP_COST
b L_exit

.ltorg

L_else:
mov DP, #0x0
L_exit:
str DP, [DP_PTR]
bl FUN_SomethingDP
pop {DP}
bx DP
.byte 0x00, 0xb5
.byte 0x04, 0x49
.byte 0x04, 0x4a
.byte 0x89, 0x18
.byte 0x08, 0x60
.byte 0x01, 0xf0
.byte 0x93, 0xfb
.byte 0x01, 0xbc
.byte 0x00, 0x47
