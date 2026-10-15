.file "_F_08091F14.S"
.thumb
    push	{r4, lr}
    ldr	r0, =DuelFieldState
    ldrb	r0, [r0, #3]
    lsl	r0, r0, #29
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_return
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_4
    b	.L_return
.L_skip_3:
    movs	r0, #0
    bl	F_0807EEC4
    movs	r0, #1
    bl	F_0807EEC4
    b	.L_return
.L_skip:
    movs	r0, #0
    bl	F_0807C78C
    movs	r0, #1
    bl	F_0807C78C
    b	.L_return
.L_skip_4:
    ldr	r4, =UnkRam_02028240
    ldrh	r0, [r4, #2]
    cmp	r0, #48
    bls	.L_skip_5
    movs	r0, #0
    bl	F_080819E0
.L_skip_5:
    ldrh	r4, [r4, #2]
    cmp	r4, #47
    bhi	.L_return
    movs	r0, #1
    bl	F_080819E0
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
