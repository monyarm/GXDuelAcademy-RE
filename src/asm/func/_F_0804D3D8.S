.file "_F_0804D3D8.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    movs	r0, #30
    ldrb	r3, [r2, #1]
    and	r0, r3
    cmp	r0, #12
    bne	.L_skip
    add	r0, r2, #0
    bl	CardEffectHandlerAtkDefChange24cards
    b	.L_skip_2
.L_skip:
    add	r0, r2, #0
    bl	F_08039FF4
.L_skip_2:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
