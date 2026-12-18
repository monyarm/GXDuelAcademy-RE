.file "_F_08094378.S"
.thumb
F_08094378:
    ldr	r0, =REG_VCOUNT
    ldrh	r0, [r0, #0]
    sub	r0, #23
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #80
    bhi	.L_F_080943A8
    ldr	r2, =REG_BG0CNT
    ldrh	r0, [r2, #0]
    movs	r1, #3
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BG0HOFS
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #14]
    b	.L_F_080943B6
    .ltorg
.L_F_080943A8:
    ldr	r2, =REG_BG0CNT
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFC
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BG0HOFS
    movs	r0, #0
.L_F_080943B6:
    strh	r0, [r1, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
