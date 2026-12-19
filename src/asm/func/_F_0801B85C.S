.file "_F_0801B85C.S"
.thumb
F_0801B85C:
    push	{r4, r5, lr}
    ldr	r4, =UnkRam_020214E0
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r5, r4, r0
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #25
    cmp	r0, #0
    bne	.L_skip
    bl	F_08091D28
    cmp	r0, #0
    beq	.L_return
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
    b	.L_return
    .ltorg
.L_skip:
    ldrh	r0, [r4, #2]
    ldrh	r1, [r4, #4]
    bl	F_08091D4C
    movs	r2, #145
    lsl	r2, r2, #4
    add	r1, r4, r2
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
