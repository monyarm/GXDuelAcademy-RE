.file "_F_080B0E18.S"
.thumb
F_080B0E18:
    push	{r4, r5, r6, r7, lr}
    movs	r4, #0
    movs	r5, #67
    movs	r2, #0
    ldr	r3, =CardListScreen
    add	r6, r3, #0
    ldr	r0, =0x00001821
    add	r7, r3, r0
.L_loop:
    ldr	r1, =0x0000181C
    add	r0, r6, r1
    ldr	r0, [r0, #0]
    lsr	r0, r2
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r1, #193
    lsl	r1, r1, #5
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, r2
    bne	.L_skip_2
    ldrb	r1, [r7, #0]
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    cmp	r2, #0
    bne	.L_skip_3
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    add	r5, #24
.L_skip_3:
    lsl	r0, r4, #1
    add	r0, r0, r4
    lsl	r0, r0, #3
    add	r0, #23
    add	r1, r5, #0
    bl	F_080B0D7C
    b	.L_skip_4
    .ltorg
.L_skip_2:
    add	r0, r4, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
.L_skip:
    add	r2, #1
    cmp	r2, #15
    ble	.L_loop
.L_skip_4:
    ldr	r0, =CardListScreen
    movs	r1, #193
    lsl	r1, r1, #5
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #27
    lsl	r2, r4, #1
    add	r2, r2, r4
    lsl	r2, r2, #3
    add	r2, #36
    movs	r0, #192
    lsl	r0, r0, #14
    orr	r2, r0
    movs	r0, #1
    bl	F_080AE5A8
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
