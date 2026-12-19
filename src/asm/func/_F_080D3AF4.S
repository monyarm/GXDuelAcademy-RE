.file "_F_080D3AF4.S"
.thumb
F_080D3AF4:
    push	{r4, lr}
    ldr	r0, =UnkRam_0203B630
    ldr	r1, =0x000017AC
    add	r4, r0, r1
    ldrb	r0, [r4, #0]
    cmp	r0, #2
    beq	.L_skip
    cmp	r0, #2
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_return
    .ltorg
.L_skip_2:
    cmp	r0, #4
    beq	.L_skip_4
    b	.L_return
.L_skip_3:
    bl	F_080B6A58
    cmp	r0, #0
    beq	.L_return
    movs	r0, #2
    b	.L_skip_5
.L_skip:
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_18E8_0
    add	r0, r0, r2
    ldrh	r4, [r0, #0]
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    cmp	r4, #0
    beq	.L_skip_6
    bl	F_080B6BC8
.L_skip_6:
    ldr	r1, =SysState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    add	r1, r4, #0
    add	r1, #12
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_18E6
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bge	.L_skip_7
    bl	F_080B6C14
.L_skip_7:
    ldr	r0, =SysState
    movs	r2, #163
    lsl	r2, r2, #1
    add	r1, r0, r2
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =UnkRam_0203B630
    ldr	r1, =0x000017AC
    add	r0, r0, r1
    movs	r1, #4
    strb	r1, [r0, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    bl	F_080D39B4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_return
    movs	r0, #0
.L_skip_5:
    strb	r0, [r4, #0]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
