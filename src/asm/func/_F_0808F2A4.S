.file "_F_0808F2A4.S"
.thumb
F_0808F2A4:
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    add	r6, r2, #0
    lsl	r3, r3, #16
    lsr	r3, r3, #11
    ldr	r0, =OBJ_VRAM
    add	r3, r3, r0
    add	r0, r4, #0
    cmp	r4, #0
    bge	.L_skip
    add	r0, r4, #7
.L_skip:
    asr	r0, r0, #3
    lsl	r1, r0, #10
    add	r3, r3, r1
    lsl	r0, r0, #3
    sub	r0, r4, r0
    lsl	r0, r0, #3
    add	r3, r3, r0
    add	r1, r5, #0
    cmp	r5, #0
    bge	.L_skip_2
    add	r1, r5, #7
.L_skip_2:
    asr	r1, r1, #3
    lsl	r0, r1, #6
    add	r3, r3, r0
    lsr	r0, r5, #31
    add	r0, r5, r0
    asr	r0, r0, #1
    lsl	r1, r1, #2
    sub	r0, r0, r1
    lsl	r0, r0, #1
    add	r3, r3, r0
    movs	r0, #1
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_3
    lsl	r0, r2, #8
    ldrb	r1, [r3, #0]
    orr	r0, r1
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #255
    lsl	r0, r0, #8
    ldrh	r1, [r3, #0]
    and	r0, r1
    orr	r0, r6
.L_skip_4:
    strh	r0, [r3, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
