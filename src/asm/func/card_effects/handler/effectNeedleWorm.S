.file "effectNeedleWorm.S"
.thumb
EffectNeedleWorm:
    push	{lr}
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    movs	r1, #5
    movs	r2, #1
    bl	F_0801AB64
.L_skip:
    movs	r0, #0
    pop	{r1}
    bx	r1
    .hword 0x0000
    movs	r1, #8
    ldrb	r0, [r0, #2]
    and	r1, r0
    movs	r0, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
