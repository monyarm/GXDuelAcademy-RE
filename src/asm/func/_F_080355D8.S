.file "_F_080355D8.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    sub	sp, #8
    add	r4, r0, #0
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x0000562E
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #30
    ldrb	r1, [r4, #0]
    lsl	r3, r1, #31
    lsr	r0, r0, #31
    lsr	r1, r3, #31
    cmp	r0, r1
    bne	.L_skip
    lsl	r0, r2, #27
    lsr	r0, r0, #29
    cmp	r0, #2
    beq	.L_skip_2
    cmp	r0, #4
    bne	.L_skip
.L_skip_2:
    ldr	r0, =0x000015CA
    lsr	r1, r3, #31
    movs	r7, #1
    add	r2, r7, #0
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r6, #14
    str	r6, [sp, #0]
    movs	r5, #0
    str	r5, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =0x000015CB
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    add	r2, r7, #0
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r6, [sp, #0]
    str	r5, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =0x000015CC
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #31
    lsr	r1, r1, #31
    add	r2, r7, #0
    lsl	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r6, [sp, #0]
    str	r5, [sp, #4]
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_3:
    add	sp, #8
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x0000562E
    add	r1, r1, r2
    ldrb	r2, [r1, #0]
    lsl	r1, r2, #30
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    beq	.L_skip_4
    lsl	r0, r2, #27
    lsr	r0, r0, #29
    cmp	r0, #1
    bne	.L_skip_4
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    bx	lr
