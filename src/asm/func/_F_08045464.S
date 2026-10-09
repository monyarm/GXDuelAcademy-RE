.file "_F_08045464.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldrb	r2, [r1, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrb	r1, [r1, #8]
    lsl	r2, r1, #28
    lsr	r2, r2, #28
    lsl	r1, r2, #5
    sub	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r2
    lsl	r1, r1, #3
    bl	F_0801AD6C
.L_skip:
    movs	r0, #0
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #15
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #2
    bne	.L_skip_2
    bl	CleanupCardActions
    movs	r4, #0
    add	r6, r5, #0
    add	r6, #9
.L_loop:
    add	r0, r6, r4
    ldrb	r0, [r0, #0]
    ldrh	r1, [r5, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #16
    bl	SendCardToGraveyard
    add	r4, #1
    cmp	r4, #1
    ble	.L_loop
    bl	ProcessCardActions
    movs	r0, #1
    ldrb	r5, [r5, #0]
    and	r0, r5
    movs	r1, #36
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r1, =0x00008024
.L_skip_3:
    add	r0, r1, #0
    bl	F_080220D4
.L_skip_2:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
