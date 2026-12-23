.file "_F_080C3090.S"
.thumb
F_080C3090:
    push	{r4, r5, lr}
    ldr	r5, =PdaScreen
    ldrh	r0, [r5, #18]
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    ldr	r4, =UnkRam_0203B710
    add	r0, r4, #0
    movs	r1, #12
    bl	FastClearMemory
    movs	r0, #113
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #16
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r0, =0xFFFFFE7F
    ldrh	r1, [r4, #0]
    and	r0, r1
    movs	r1, #128
    orr	r0, r1
    strh	r0, [r4, #0]
    ldr	r0, =VRAM + 0x1000
    movs	r1, #128
    lsl	r1, r1, #4
    bl	FastClearMemory
    bl	F_080C29F4
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =UnkRam_0203B710
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    bl	F_080C2D40
.L_skip_6:
    ldrh	r0, [r5, #18]
    add	r0, #1
    strh	r0, [r5, #18]
    b	.L_skip_4
    .ltorg
.L_skip_5:
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =ui_pda_schedule_panels_pal
    movs	r2, #32
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =ui_pda_schedule_panels
    movs	r2, #22
    movs	r3, #12
    bl	LoadTiles2D
    movs	r0, #0
    strh	r0, [r5, #18]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
