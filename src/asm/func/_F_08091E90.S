.file "_F_08091E90.S"
.thumb
    push	{lr}
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    ldr	r0, =DuelFieldState
    ldrb	r0, [r0, #3]
    lsl	r0, r0, #29
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    add	r0, r1, #0
    bl	F_0807DE38
    b	.L_skip_6
.L_skip:
    add	r0, r1, #0
    bl	F_0807BCD4
    b	.L_skip_6
.L_skip_5:
    add	r0, r1, #0
    bl	F_08080BE8
.L_skip_6:
    add	r2, r0, #0
.L_skip_4:
    add	r0, r2, #0
    pop	{r1}
    bx	r1
