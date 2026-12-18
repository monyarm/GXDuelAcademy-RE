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
    bls .L_L_else
    sub DP, DP_COST
    b L_exit
    .ltorg

.L_L_else:
    mov DP, #0x0

L_exit:
    str DP, [DP_PTR]
    bl F_080E6EF8
    pop {DP}
    bx DP
