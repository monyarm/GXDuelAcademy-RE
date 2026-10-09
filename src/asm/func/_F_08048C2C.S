.file "_F_08048C2C.S"
.thumb
    push	{r4, lr}
    add	r2, r0, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r3, r0, r1
    ldrb	r1, [r3, #0]
    add	r4, r0, #0
    cmp	r1, #127
    beq	.L_skip_2
    cmp	r1, #127
    bgt	.L_skip_3
    cmp	r1, #126
    beq	.L_skip_4
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r1, #128
    bne	.L_skip
    ldr	r1, =0x000007C7
    add	r0, r0, r1
    movs	r1, #3
    strb	r1, [r0, #0]
    ldrb	r0, [r3, #0]
    sub	r0, #1
    strb	r0, [r3, #0]
.L_skip_2:
    ldr	r0, =0x000007C7
    add	r4, r4, r0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip
    ldrb	r2, [r2, #0]
    lsl	r2, r2, #31
    lsr	r0, r2, #31
    add	r2, r0, #0
    movs	r1, #1
    sub	r1, r1, r2
    movs	r2, #11
    movs	r3, #1
    bl	F_0806CA2C
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r1, =0x000007C7
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldrb	r0, [r4, #0]
    sub	r0, #1
    strb	r0, [r4, #0]
    movs	r0, #126
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =0xFFFFFE00
    add	sp, r4
    add	r7, r0, #0
    movs	r0, #30
    ldrb	r1, [r7, #1]
    and	r0, r1
    cmp	r0, #8
    bne	.L_skip_6
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r1, [r7, #0]
    lsl	r4, r1, #23
    lsr	r1, r4, #24
    ldr	r6, =PlayerDuelData
    add	r3, r1, #0
    movs	r2, #127
    and	r2, r3
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    add	r4, r1, #0
    movs	r5, #128
    add	r2, r5, #0
    and	r2, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #23
    ldr	r4, =0x00002B08
    mul	r2, r4
    add	r3, r3, r2
    add	r3, r3, r6
    ldrh	r3, [r3, #36]
    lsl	r3, r3, #17
    lsr	r3, r3, #17
    movs	r2, #1
    bl	F_0801859C
    ldrh	r7, [r7, #0]
    lsl	r0, r7, #23
    lsr	r0, r0, #24
    and	r5, r0
    movs	r0, #36
    cmp	r5, #0
    beq	.L_skip_7
    ldr	r0, =0x00008024
.L_skip_7:
    bl	F_080220D4
.L_skip_6:
    movs	r0, #0
    movs	r3, #128
    lsl	r3, r3, #2
    add	sp, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
