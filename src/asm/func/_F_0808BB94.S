.file "_F_0808BB94.S"
.thumb
F_0808BB94:
    push	{r4, r5, r6, lr}
    ldr	r1, =ScreenWork
    ldrb	r0, [r1, #20]
    add	r0, #48
    lsl	r2, r0, #24
    movs	r0, #224
    lsl	r0, r0, #19
    and	r0, r2
    lsr	r6, r0, #24
    add	r5, r1, #0
    cmp	r6, #0
    bne	.L_skip
    lsr	r0, r2, #27
    add	r1, r0, #0
    add	r1, #25
    cmp	r1, #31
    bls	.L_skip_2
    add	r0, r1, #0
    sub	r0, #32
    lsl	r0, r0, #24
    lsr	r1, r0, #24
.L_skip_2:
    ldrb	r0, [r5, #22]
    add	r0, #25
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    ldrb	r3, [r5, #21]
    add	r0, r3, #5
    cmp	r2, r0
    blt	.L_skip_3
    sub	r0, r2, #5
    sub	r0, r0, r3
    lsl	r0, r0, #24
    lsr	r2, r0, #24
.L_skip_3:
    lsl	r0, r1, #1
    ldr	r4, =VRAM + 0xC00
    add	r1, r0, r4
    add	r4, r2, #1
    cmp	r2, r3
    bls	.L_skip_4
    strh	r6, [r1, #0]
    ldr	r1, =VRAM + 0xC40
    add	r0, r0, r1
    strh	r6, [r0, #0]
    b	.L_skip_5
    .ltorg
.L_skip_4:
    strh	r4, [r1, #0]
    ldr	r2, =VRAM + 0xC40
    add	r1, r0, r2
    add	r0, r4, #0
    add	r0, #64
    strh	r0, [r1, #0]
.L_skip_5:
    ldrb	r0, [r5, #22]
    add	r0, #1
    strb	r0, [r5, #22]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldrb	r1, [r5, #21]
    add	r1, #5
    cmp	r0, r1
    blt	.L_skip
    movs	r0, #0
    strb	r0, [r5, #22]
.L_skip:
    ldr	r1, =REG_BG1HOFS
    ldrb	r0, [r5, #20]
    add	r0, #1
    strb	r0, [r5, #20]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    strh	r0, [r1, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
