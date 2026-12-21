.file "eventNpcActive.S"
.thumb
@ Event opcode 7: returns 0 while a matching character is active on stage.
EventNpcActive:
    push	{r4, r5, r6, lr}
    ldrh	r3, [r0, #0]
    movs	r4, #1
    ldr	r2, =UnkRam_03002EF0
    add	r1, r2, #0
    add	r5, r1, #0
    add	r5, #172
.L_loop:
    ldrh	r0, [r1, #12]
    cmp	r0, r3
    beq	.L_skip
    cmp	r3, #36
    bne	.L_skip_2
.L_skip:
    movs	r6, #228
    lsl	r6, r6, #1
    add	r0, r2, r6
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    cmp	r0, #0
    bge	.L_skip_2
    movs	r4, #0
.L_skip_2:
    add	r2, #20
    add	r1, #172
    cmp	r1, r5
    bls	.L_loop
    add	r0, r4, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
