.file "_F_080BF830.S"
.thumb
F_080BF830:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #8
    ldr	r7, =PdaScreen
    ldrh	r0, [r7, #18]
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    movs	r0, #224
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #3
    bl	FastClearMemory
    ldr	r0, =VRAM + 0x1000
    movs	r5, #128
    lsl	r5, r5, #4
    add	r1, r5, #0
    bl	FastClearMemory
    movs	r4, #128
    lsl	r4, r4, #19
    ldrh	r1, [r4, #0]
    ldr	r0, =0x0000FDFF
    and	r0, r1
    strh	r0, [r4, #0]
    ldr	r6, =VRAM + 0x1800
    add	r0, r6, #0
    add	r1, r5, #0
    bl	FastClearMemory
    ldr	r1, =REG_BG0CNT
    movs	r2, #193
    lsl	r2, r2, #2
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r0, #8
    str	r0, [sp, #0]
    ldr	r0, =scene_pda_ui_1
    str	r0, [sp, #4]
    add	r0, r6, #0
    movs	r1, #0
    movs	r2, #0
    movs	r3, #15
    bl	F_080C45E0
    ldrh	r0, [r4, #0]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    orr	r0, r1
    strh	r0, [r4, #0]
    ldrh	r1, [r4, #0]
    ldr	r0, =0x000097FF
    and	r0, r1
    strh	r0, [r4, #0]
    bl	BgResetOffsets
    b	.L_skip_7
    .ltorg
.L_skip:
    bl	F_080C46A4
    b	.L_skip_7
.L_skip_5:
    bl	ShowPdaScreen
.L_skip_7:
    ldrh	r0, [r7, #18]
    add	r0, #1
    strh	r0, [r7, #18]
    b	.L_skip_4
.L_skip_6:
    bl	F_080C4BDC
    movs	r0, #0
    strh	r0, [r7, #18]
    movs	r0, #1
    b	.L_skip_8
.L_skip_4:
    movs	r0, #0
.L_skip_8:
    add	sp, #8
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
