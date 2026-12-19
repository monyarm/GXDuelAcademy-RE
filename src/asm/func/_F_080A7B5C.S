.file "_F_080A7B5C.S"
.thumb
F_080A7B5C:
    push	{r4, r5, lr}
    ldr	r4, =SysState
    movs	r0, #238
    lsl	r0, r0, #1
    add	r4, r4, r0
    ldr	r5, [r4, #0]
    bl	F_080A7BF4
    ldr	r2, [r4, #0]
    movs	r1, #127
    and	r0, r1
    lsl	r0, r0, #2
    ldr	r1, =0xFFFFFE03
    ldrh	r3, [r2, #0]
    and	r1, r3
    orr	r1, r0
    strh	r1, [r2, #0]
    ldr	r4, [r4, #0]
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #25
    ldrh	r3, [r5, #14]
    cmp	r0, r3
    bcc	.L_skip
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #1
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    movs	r1, #2
.L_skip_2:
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r0, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r5, #4]
    str	r1, [r0, #0]
    bl	F_080A553C
    bl	UpdateHeadChecksum
    movs	r0, #1
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
