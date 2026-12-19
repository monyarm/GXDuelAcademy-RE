.file "_F_0801EF6C.S"
.thumb
F_0801EF6C:
    push	{r4, r5, lr}
    ldr	r5, =UnkRam_020214E0
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r4, r5, r0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #25
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #22
    movs	r1, #0
    bl	F_0800A37C
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_return
    .ltorg
.L_skip:
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_0202787E - PlayerDuelData
    add	r1, r1, r2
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    bl	F_080E6DE0
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r5, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
