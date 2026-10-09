.file "_F_080351E8.S"
.thumb
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    movs	r4, #0
    movs	r6, #1
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r4, #0
    bl	F_0800E874
    ldr	r1, =card_total_number
    ldrh	r1, [r1, #0]
    cmp	r0, r1
    bgt	.L_skip
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r4, #0
    bl	F_0800E874
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r4, #0
    bl	F_0800E888
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r4, #1
    cmp	r4, #10
    ble	.L_loop
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, lr}
    add	r4, r0, #0
    add	r3, r1, #0
    ldr	r2, =PlayerDuelData
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r0, r0, r2
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    add	r1, r3, #0
    bl	EffectActivationGatekeeper
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return_2:
    pop	{r4}
    pop	{r1}
    bx	r1
