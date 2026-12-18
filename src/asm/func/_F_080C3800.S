.file "_F_080C3800.S"
.thumb
F_080C3800:
    push	{r4, r5, lr}
    sub	sp, #8
    ldr	r5, =PdaScreen
    ldrh	r4, [r5, #18]
    cmp	r4, #1
    beq	.L_skip
    cmp	r4, #1
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r4, #2
    beq	.L_skip_5
    cmp	r4, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    bl	F_080E27CC
    ldr	r0, =PLTT + 0x10
    strh	r4, [r0, #0]
    ldr	r0, =VRAM + 0x800
    movs	r1, #144
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    ldr	r1, =scene_pda_ui_2
    str	r1, [sp, #4]
    movs	r1, #2
    movs	r2, #0
    movs	r3, #13
    bl	CardPileBackgroundLoad
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000F7FF
    and	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	F_080C46A4
    b	.L_skip_7
.L_skip_5:
    bl	ShowPdaScreen
.L_skip_7:
    ldrh	r0, [r5, #18]
    add	r0, #1
    strh	r0, [r5, #18]
    b	.L_skip_4
.L_skip_6:
    bl	F_080C4BDC
    movs	r0, #0
    strh	r0, [r5, #18]
    movs	r0, #1
    b	.L_skip_8
.L_skip_4:
    movs	r0, #0
.L_skip_8:
    add	sp, #8
    pop	{r4, r5}
    pop	{r1}
    bx	r1
