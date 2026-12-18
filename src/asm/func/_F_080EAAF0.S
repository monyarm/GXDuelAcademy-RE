.file "_F_080EAAF0.S"
.thumb
F_080EAAF0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	r8, r1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    movs	r5, #0
    movs	r7, #136
    lsl	r7, r7, #14
.L_loop:
    movs	r4, #0
    ldr	r0, =TimedDuelScreen
    ldrb	r1, [r0, #22]
    lsr	r0, r1, #4
    add	r0, r0, r5
    lsl	r1, r1, #28
    lsr	r1, r1, #28
    bl	F_080F24A4
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    cmp	r8, r5
    beq	.L_skip
    movs	r0, #5
    sub	r0, r0, r5
    lsl	r0, r0, #3
    cmp	r6, r0
    ble	.L_skip
    sub	r1, r6, r0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #18
    lsr	r4, r0, #16
.L_skip:
    cmp	r4, #239
    bhi	.L_skip_2
    add	r0, r4, #0
    add	r0, #184
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsr	r1, r7, #16
    bl	F_080EA9E0
.L_skip_2:
    movs	r0, #192
    lsl	r0, r0, #13
    add	r7, r7, r0
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
