.file "_F_08045A50.S"
.thumb
    push	{r4, r5, r6, lr}
    ldr	r6, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #31
    lsr	r0, r3, #31
    ldr	r4, =0x00002B08
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r5, #63
    add	r0, r5, #0
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #4
    bhi	.L_skip
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r6
    ldrb	r2, [r1, #27]
    lsr	r3, r2, #7
    add	r2, r5, #0
    ldrb	r1, [r1, #28]
    and	r2, r1
    lsl	r2, r2, #1
    orr	r2, r3
    movs	r1, #5
    sub	r1, r1, r2
    bl	F_0801B28C
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
    push	{lr}
    movs	r1, #1
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #47
    cmp	r1, #0
    bne	.L_skip_2
    ldr	r0, =0x0000802F
.L_skip_2:
    movs	r1, #1
    bl	F_08022084
    movs	r0, #0
    pop	{r1}
    bx	r1
    .ltorg
    push	{lr}
    movs	r1, #1
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r0, #54
    cmp	r1, #0
    bne	.L_skip_3
    ldr	r0, =0x00008036
.L_skip_3:
    ldr	r1, =0x00001504
    movs	r2, #1
    bl	DrawDialogueNumber
    movs	r0, #0
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
