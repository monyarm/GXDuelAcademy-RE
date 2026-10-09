.file "_F_080D6708.S"
.thumb
    push	{lr}
    sub	sp, #4
    lsl	r0, r0, #16
    ldr	r1, =card_stats
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip
    cmp	r0, #22
    bne	.L_skip_2
    ldr	r2, =0x090BC5F8
    ldr	r3, =0x090BC438
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r2, =0x090BC618
    ldr	r3, =0x090BC4B8
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    lsr	r0, r1, #29
    ldr	r2, =0x090BC538
    ldr	r3, =0x090BC138
    sub	r0, #1
    lsl	r1, r0, #5
    add	r2, r1, r2
    lsl	r0, r0, #7
    add	r3, r0, r3
.L_skip_3:
    ldr	r0, =0x00060056
    ldr	r1, =0x040E0002
    str	r2, [sp, #0]
    movs	r2, #80
    bl	F_080021CC
    add	sp, #4
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
