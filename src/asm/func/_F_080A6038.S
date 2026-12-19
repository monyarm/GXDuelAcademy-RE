.file "_F_080A6038.S"
.thumb
F_080A6038:
    push	{r4, r5, lr}
    add	r4, r1, #0
    lsl	r2, r2, #16
    lsr	r5, r2, #16
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #9
    ldr	r1, =card_palettes
    add	r1, r0, r1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =exam_ui_palettes_table
    ldr	r1, [r0, #28]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =exam_ui_palettes_table
    ldr	r1, [r0, #32]
.L_skip_3:
    cmp	r5, #1
    bne	.L_skip_4
    lsl	r0, r4, #1
    ldr	r2, =OBJ_PLTT
    add	r0, r0, r2
    movs	r2, #128
    bl	F_080E1CBC
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    lsl	r0, r4, #1
    movs	r2, #160
    lsl	r2, r2, #19
    add	r0, r0, r2
    movs	r2, #128
    bl	F_080E1CBC
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
