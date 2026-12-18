.file "costMakiu.S"
.thumb
CostMakiu:
@ name: low confidence, shared by #5099; Makiu
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldr	r0, =0x00002AA6
    add	r1, r1, r0
    movs	r0, #64
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
