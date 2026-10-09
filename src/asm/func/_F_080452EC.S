.file "_F_080452EC.S"
.thumb
    push	{r4, lr}
    sub	sp, #8
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =0x0000135D
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r1, [r4, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    ldrb	r1, [r4, #9]
    add	r0, r4, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip
    ldr	r3, =PlayerDuelData
    ldrb	r2, [r4, #9]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_2
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #9]
    movs	r2, #0
    bl	F_0801A2BC
    b	.L_skip
    .ltorg
.L_skip_2:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #9]
    movs	r2, #1
    movs	r3, #0
    bl	F_0801A36C
.L_skip:
    movs	r0, #0
    add	sp, #8
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    add	r1, r0, #0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    and	r0, r2
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =0x0000803B
.L_skip_3:
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #14
    bl	DrawDialogueNumber
    movs	r0, #0
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
