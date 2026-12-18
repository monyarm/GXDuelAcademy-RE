.file "_F_08094318.S"
.thumb
F_08094318:
    push	{r4, r5, lr}
    sub	sp, #4
    ldr	r4, [sp, #16]
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    lsl	r3, r3, #24
    lsr	r3, r3, #24
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    ldr	r0, =DuelFieldState
    ldrb	r0, [r0, #3]
    lsl	r0, r0, #29
    lsr	r0, r0, #30
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    str	r4, [sp, #0]
    add	r0, r5, #0
    bl	F_0807EAA8
    b	.L_skip_4
.L_skip:
    str	r4, [sp, #0]
    add	r0, r5, #0
    bl	F_0807C6D4
    b	.L_skip_4
.L_skip_5:
    str	r4, [sp, #0]
    add	r0, r5, #0
    bl	F_080818F8
.L_skip_4:
    add	sp, #4
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
