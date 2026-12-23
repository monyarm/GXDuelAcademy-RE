.file "_F_080BAFF8.S"
.thumb
F_080BAFF8:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    ldr	r5, =UnkRam_02028250
    ldrb	r4, [r5, #16]
    cmp	r4, #0
    beq	.L_skip
    cmp	r4, #1
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r0, =OBJ_VRAM + 0x2B40
    ldr	r1, =ui_hand_cursor
    movs	r2, #4
    movs	r3, #8
    bl	LoadTiles2D
    ldrb	r0, [r5, #16]
    add	r0, #1
    strb	r0, [r5, #16]
    strb	r4, [r5, #18]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrb	r0, [r5, #18]
    add	r1, r0, #1
    strb	r1, [r5, #18]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, r2
    bls	.L_skip_4
    movs	r0, #0
    strb	r0, [r5, #16]
    strb	r0, [r5, #18]
    movs	r0, #1
    b	.L_return
.L_skip_4:
    ldr	r2, =tutorial_hand_positions
    lsl	r1, r3, #3
    add	r0, r2, #4
    add	r0, r1, r0
    ldr	r0, [r0, #0]
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080BAF54
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
