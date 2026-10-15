.file "_F_08047938.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r6, =PlayerDuelData
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r7, =0x00002B08
    mul	r1, r7
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    bge	.L_skip_2
    mov	r8, r6
    movs	r6, #1
.L_loop:
    lsl	r2, r3, #31
    lsr	r0, r2, #31
    sub	r0, r6, r0
    mul	r0, r7
    add	r0, r4, r0
    ldr	r1, =0x00002824
    add	r1, r8
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r2, r2, #31
    add	r1, r6, #0
    and	r1, r2
    lsl	r1, r1, #15
    orr	r1, r6
    ldrh	r3, [r5, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    add	r4, #1
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r0, #0
    mul	r1, r7
    add	r1, r8
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    blt	.L_loop
.L_skip_2:
    movs	r4, #0
    movs	r6, #1
    ldr	r7, =TargetSelect
.L_loop_2:
    ldrb	r1, [r5, #0]
    lsl	r2, r1, #31
    lsr	r0, r2, #31
    sub	r0, r6, r0
    movs	r1, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r7
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_3
    lsr	r0, r2, #31
    add	r1, r6, #0
    and	r1, r0
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r5, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_3:
    add	r4, #1
    cmp	r4, #10
    ble	.L_loop_2
    bl	ProcessCardActions
.L_skip:
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r2, =PlayerDuelData
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    ldr	r0, =0x00002B08
    mul	r1, r0
    add	r1, r1, r2
    sub	r0, #98
    add	r1, r1, r0
    movs	r0, #32
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_4:
    movs	r0, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_5
    ldr	r2, =PlayerDuelData
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mul	r1, r0
    add	r1, r1, r2
    ldr	r0, =0x00002AEF
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_5:
    movs	r0, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
