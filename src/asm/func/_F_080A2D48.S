.file "_F_080A2D48.S"
.thumb
F_080A2D48:
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    cmp	r1, #0
    bne	.L_skip
    movs	r1, #1
.L_skip:
    ldr	r0, =RoomState
    strh	r1, [r0, #18]
    cmp	r2, #1
    bne	.L_skip_2
    ldr	r1, =REG_BLDALPHA
    movs	r2, #128
    lsl	r2, r2, #5
    add	r0, r2, #0
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r1, =REG_BLDALPHA
    movs	r0, #16
.L_skip_3:
    strh	r0, [r1, #0]
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00001748
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r2, =REG_BG0CNT
    ldrh	r1, [r2, #0]
    ldr	r3, =0x0000FFFC
    add	r0, r3, #0
    and	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    movs	r1, #1
    orr	r0, r1
    strh	r0, [r2, #0]
    add	r2, #2
    ldrh	r1, [r2, #0]
    add	r0, r3, #0
    and	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    movs	r1, #2
    orr	r0, r1
    strh	r0, [r2, #0]
    add	r2, #2
    ldrh	r1, [r2, #0]
    add	r0, r3, #0
    and	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    movs	r1, #3
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BG3CNT
    ldrh	r0, [r1, #0]
    and	r3, r0
    strh	r3, [r1, #0]
    ldrh	r0, [r1, #0]
    strh	r0, [r1, #0]
    movs	r1, #0
    ldr	r0, =RoomState
    movs	r2, #0
    add	r0, #20
.L_loop:
    strh	r2, [r0, #0]
    add	r0, #2
    add	r1, #1
    cmp	r1, #7
    bls	.L_loop
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
