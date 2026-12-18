.file "_F_080A2D24.S"
.thumb
F_080A2D24:
    push	{lr}
    ldrb	r1, [r0, #0]
    cmp	r1, #0
    bne	.L_skip_9
    bl	F_080F1CF0
    b	.L_skip_10
.L_skip_9:
    ldr	r0, =sound_sfx_index
    lsl	r1, r1, #1
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
    bl	F_080E6D88
.L_skip_10:
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
