.file "_F_08033254.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    ldr	r0, [r2, #0]
    ldr	r1, =0x0007FE00
    and	r0, r1
    movs	r1, #152
    lsl	r1, r1, #7
    cmp	r0, r1
    beq	.L_skip
    ldrb	r2, [r2, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_2
.L_skip:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, lr}
    add	r4, r0, #0
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r4, #0]
    lsl	r3, r0, #31
    lsr	r1, r3, #31
    movs	r0, #1
    sub	r0, r0, r1
    ldr	r1, =0x00002B08
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip_3
    lsr	r0, r3, #31
    ldrh	r4, [r4, #0]
    lsl	r1, r4, #23
    lsr	r1, r1, #24
    movs	r2, #250
    lsl	r2, r2, #2
    bl	F_08030280
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_2:
    pop	{r4}
    pop	{r1}
    bx	r1
