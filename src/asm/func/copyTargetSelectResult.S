.file "copyTargetSelectResult.S"
.thumb
CopyTargetSelectResult:
    push	{r4, r5, lr}
    add	r5, r0, #0
    movs	r3, #0
    cmp	r3, r1
    bge	.L_return
    ldr	r4, =UnkRam_020278A6
.L_loop:
    asr	r2, r3, #1
    movs	r0, #1
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip
    add	r0, r2, #1
    lsl	r0, r0, #1
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #8
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r0, r2, #1
    lsl	r0, r0, #1
    add	r0, r0, r4
    ldrb	r2, [r0, #0]
.L_skip_2:
    add	r0, r5, r3
    strb	r2, [r0, #0]
    add	r3, #1
    cmp	r3, r1
    blt	.L_loop
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
