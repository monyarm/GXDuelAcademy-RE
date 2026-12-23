.file "_F_080F1A48.S"
.thumb
F_080F1A48:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
.L_F_080F1A4C:
    add	r0, r2, #0
    mul	r0, r1
.L_F_080F1A50:
    asr	r0, r0, #4
    movs	r1, #16
.L_F_080F1A54:
    sub	r4, r1, r0
    ldr	r2, =SongTracks + 0xA0
    movs	r6, #128
    movs	r3, #7
.L_loop:
    ldrb	r1, [r2, #31]
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r1, #14
.L_F_080F1A68:
    ldrsh	r0, [r2, r1]
    cmp	r0, r5
    bne	.L_skip
    add	r0, r2, #0
    add	r0, #36
    strb	r4, [r0, #0]
.L_skip:
    add	r2, #40
    sub	r3, #1
.L_F_080F1A78:
    cmp	r3, #0
    bge	.L_loop
    add	r0, r4, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
