.file "_F_0802E2A4.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r0, #0
    bl	CleanupCardActions
    movs	r4, #0
    ldr	r6, =PlayerDuelData
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r5, =0x00002B08
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    mul	r0, r5
    add	r0, r4, r0
    ldr	r2, =0x00002824
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    ldrh	r1, [r7, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #1
    bl	SendCardToGraveyard
    add	r4, #1
    ldrb	r3, [r7, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
.L_skip:
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r6
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    blt	.L_loop
    movs	r4, #0
    ldr	r1, =PlayerDuelData
    mov	r8, r1
.L_loop_3:
    add	r6, r4, #1
    movs	r0, #11
    add	r1, r4, #0
    mul	r1, r0
    ldr	r0, =0x00005610
    add	r0, r8
    add	r4, r1, r0
    movs	r5, #10
.L_loop_2:
    ldrb	r0, [r4, #0]
    cmp	r0, #255
    beq	.L_skip_2
    ldrh	r1, [r7, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #1
    bl	SendCardToGraveyard
.L_skip_2:
    add	r4, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_2
    add	r4, r6, #0
    cmp	r4, #1
    ble	.L_loop_3
    bl	ProcessCardActions
    movs	r0, #1
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    push	{lr}
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    movs	r1, #2
    bl	F_08019718
    movs	r0, #1
    pop	{r1}
    bx	r1
    push	{lr}
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    movs	r1, #3
    bl	F_08019718
    movs	r0, #1
    pop	{r1}
    bx	r1
