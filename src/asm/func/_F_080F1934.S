.file "_F_080F1934.S"
.thumb
F_080F1934:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r6, r0, #0
    cmp	r1, #63
    bgt	.L_skip
    add	r4, r1, #0
    movs	r5, #63
    b	.L_skip_2
.L_skip:
    movs	r4, #63
    movs	r0, #127
    sub	r5, r0, r1
.L_skip_2:
    movs	r0, #128
    mov	ip, r0
    movs	r3, #7
    ldr	r0, =SongTracks + 0xA0
    add	r2, r0, #0
    add	r2, #14
    movs	r7, #128
.L_loop:
    ldrb	r1, [r2, #17]
    add	r0, r7, #0
    and	r0, r1
.L_F_080F1960:
    cmp	r0, #0
    beq	.L_skip_3
    movs	r1, #0
    ldrsh	r0, [r2, r1]
    cmp	r0, r6
    bne	.L_skip_3
    strb	r4, [r2, #24]
    strb	r5, [r2, #25]
    ldrb	r0, [r2, #20]
    mov	r1, ip
    orr	r0, r1
.L_F_080F1976:
    strb	r0, [r2, #20]
.L_skip_3:
    add	r2, #40
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop
.L_F_080F1980:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
