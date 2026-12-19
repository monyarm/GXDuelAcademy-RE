.file "_F_080AF5D8.S"
.thumb
F_080AF5D8:
    ldr	r0, =REG_VCOUNT
    ldrh	r0, [r0, #0]
    add	r1, r0, #0
    sub	r0, #115
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #10
    bhi	.L_skip
    ldr	r3, =CardListScreen
    ldr	r0, =CardListScreen_unk_1818_0
    add	r1, r3, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =REG_BLDCNT
    movs	r0, #0
    strh	r0, [r1, #0]
.L_skip_2:
    ldr	r2, =REG_BG0CNT
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFC
    and	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    movs	r1, #2
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BG0HOFS
    ldr	r2, =CardListScreen_unk_18D8_0
    add	r0, r3, r2
    ldrh	r2, [r0, #0]
    lsr	r0, r2, #7
    b	.L_skip_3
    .ltorg
.L_skip:
    add	r0, r1, #0
    sub	r0, #147
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #10
    bhi	.L_return
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_1818_0
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003F41
    add	r0, r2, #0
    strh	r0, [r1, #0]
.L_skip_4:
    ldr	r2, =REG_BG0CNT
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFC
    and	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    movs	r1, #1
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BG0HOFS
    movs	r0, #0
.L_skip_3:
    strh	r0, [r1, #0]
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
