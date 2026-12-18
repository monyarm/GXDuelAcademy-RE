.file "_F_0809BFB8.S"
.thumb
F_0809BFB8:
    push	{r4, r5, r6, r7, lr}
    ldr	r2, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r5, #0
    ldr	r0, =UnkRam_03002EF0
    add	r6, r2, #0
    movs	r1, #220
    lsl	r1, r1, #1
    add	r4, r0, r1
.L_loop:
    ldrb	r2, [r4, #16]
    lsl	r0, r2, #30
    cmp	r0, #0
    bge	.L_skip_2
    add	r0, r5, #0
    bl	F_0809BE78
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_2
    movs	r3, #3
    neg	r3, r3
    add	r0, r3, #0
    ldrb	r7, [r4, #16]
    and	r0, r7
    strb	r0, [r4, #16]
.L_skip_2:
    lsl	r0, r5, #16
    lsr	r0, r0, #16
    ldrh	r2, [r4, #0]
    ldrh	r3, [r6, #4]
    sub	r1, r2, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldrh	r7, [r4, #2]
    ldrh	r3, [r6, #6]
    sub	r2, r7, r3
    lsl	r2, r2, #16
    orr	r1, r2
    bl	F_08002024
    add	r4, #20
    add	r5, #1
    cmp	r5, #1
    bls	.L_loop
.L_skip:
    bl	F_08001E28
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
