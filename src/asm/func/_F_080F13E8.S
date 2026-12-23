.file "_F_080F13E8.S"
.thumb
F_080F13E8:
    push	{r4, lr}
    add	r3, r0, #0
    movs	r4, #128
    add	r0, r1, #0
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #15
    and	r0, r1
    sub	r1, r0, #4
.L_skip:
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #3
    ldr	r1, =SongTracks + 0xA0
    add	r2, r0, r1
    cmp	r3, #0
    bge	.L_skip_2
    ldrb	r1, [r2, #31]
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrb	r1, [r2, #31]
    add	r0, r4, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    movs	r1, #14
    ldrsh	r0, [r2, r1]
    cmp	r0, r3
    bne	.L_skip_5
.L_skip_3:
    movs	r0, #1
    b	.L_return
.L_skip_5:
    ldr	r0, =SoundDriver
    movs	r1, #218
    lsl	r1, r1, #2
    add	r0, r0, r1
    movs	r1, #0
    ldrsh	r0, [r0, r1]
    cmp	r0, r3
    beq	.L_skip_6
.L_skip_4:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #2
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
