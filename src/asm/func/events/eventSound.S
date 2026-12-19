.file "eventSound.S"
.thumb
EventSound:
    push	{lr}
    ldrb	r1, [r0, #0]
    cmp	r1, #0
    bne	.L_skip_9
    bl	StopSfx
    b	.L_skip_10
.L_skip_9:
    ldr	r0, =sound_sfx_index
    lsl	r1, r1, #1
    add	r1, r1, r0
    ldrh	r0, [r1, #0]
    bl	PlaySfx
.L_skip_10:
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
