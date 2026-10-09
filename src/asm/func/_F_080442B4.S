.file "_F_080442B4.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    movs	r0, #15
    ldrb	r2, [r1, #8]
    and	r0, r2
    cmp	r0, #1
    bne	.L_skip
    ldrb	r0, [r1, #9]
    movs	r1, #0
    bl	F_0800E874
    lsl	r0, r0, #16
.L_skip:
    movs	r0, #0
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    bl	CleanupCardActions
    movs	r1, #0
    ldr	r0, =PlayerDuelData
    mov	r9, r0
.L_loop_2:
    add	r0, r1, #1
    mov	r8, r0
    movs	r0, #11
    mul	r1, r0
    ldr	r0, =0x00005610
    add	r0, r9
    add	r5, r1, r0
    movs	r7, #4
.L_loop:
    ldrb	r4, [r5, #0]
    cmp	r4, #0
    beq	.L_skip_3
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_0802AE48
    cmp	r0, #0
    beq	.L_skip_3
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    bl	SendCardToGraveyard
.L_skip_3:
    add	r5, #1
    sub	r7, #1
    cmp	r7, #0
    bge	.L_loop
    mov	r1, r8
    cmp	r1, #1
    ble	.L_loop_2
    bl	ProcessCardActions
.L_skip_2:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
