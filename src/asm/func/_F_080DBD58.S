.file "_F_080DBD58.S"
.thumb
F_080DBD58:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r0, #0
    ldr	r2, =SysState
    movs	r1, #224
    lsl	r1, r1, #1
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    lsl	r0, r7, #3
    sub	r0, r0, r7
    lsl	r0, r0, #1
    ldr	r3, =0x000004AC
    add	r1, r1, r3
    add	r1, r1, r0
    ldrb	r6, [r1, #0]
    add	r6, #6
    lsl	r0, r6, #24
    lsr	r5, r0, #24
    movs	r1, #176
    lsl	r1, r1, #8
    add	r0, r1, #0
    orr	r5, r0
    movs	r4, #0
    mov	r8, r2
    b	.L_skip
    .ltorg
.L_loop:
    add	r1, r7, r4
    add	r0, r1, #0
    cmp	r1, #0
    bge	.L_skip_2
    add	r0, #63
.L_skip_2:
    asr	r2, r0, #6
    lsl	r0, r2, #6
    sub	r2, r1, r0
    movs	r0, #224
    lsl	r0, r0, #1
    add	r0, r8
    ldr	r1, [r0, #0]
    lsl	r0, r2, #3
    sub	r0, r0, r2
    lsl	r0, r0, #1
    ldr	r2, =0x000004AC
    add	r1, r1, r2
    add	r1, r1, r0
    ldr	r0, =0x0000F0FF
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, r5
    bne	.L_skip_3
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r4, #1
.L_skip:
    add	r0, r6, #0
    movs	r1, #6
    bl	F_080F2574
    add	r0, #3
    cmp	r4, r0
    bcc	.L_loop
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
