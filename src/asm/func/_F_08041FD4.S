.file "_F_08041FD4.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #127
    beq	.L_skip_2
    cmp	r0, #128
    bne	.L_skip
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #21
    movs	r2, #0
    movs	r3, #0
    bl	F_08026970
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005656
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_3
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r2, #9]
    ldrh	r2, [r2, #0]
    lsl	r2, r2, #23
    lsr	r2, r2, #24
    bl	F_080184C0
.L_skip_3:
    movs	r0, #126
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_4
    movs	r0, #1
    ldrb	r2, [r1, #0]
    and	r0, r2
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =0x0000803B
.L_skip_5:
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #14
    bl	DrawDialogueNumber
.L_skip_4:
    movs	r0, #0
    pop	{r1}
    bx	r1
    .ltorg
