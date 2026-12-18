.file "_F_0809F3DC.S"
.thumb
F_0809F3DC:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =SysState
    ldr	r1, =0x000001F3
    add	r7, r0, r1
    ldrb	r2, [r7, #0]
    lsr	r1, r2, #6
    movs	r2, #250
    lsl	r2, r2, #1
    add	r6, r0, r2
    movs	r5, #63
    add	r0, r5, #0
    ldrb	r2, [r6, #0]
    and	r0, r2
    lsl	r4, r0, #2
    orr	r4, r1
    cmp	r4, #0
    beq	.L_skip
    cmp	r4, #1
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_3
    movs	r0, #128
    lsl	r0, r0, #19
    strh	r4, [r0, #0]
    ldrb	r3, [r7, #0]
    lsr	r0, r3, #6
    add	r1, r5, #0
    ldrb	r2, [r6, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r5, #0
    and	r0, r3
    orr	r0, r2
    strb	r0, [r7, #0]
    lsr	r1, r1, #2
    and	r1, r5
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r6, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #0]
    b	.L_skip_3
    .ltorg
.L_skip_2:
    movs	r4, #0
.L_loop:
    add	r0, r4, #0
    bl	F_080BD6C8
    add	r4, #1
    cmp	r4, #2
    bls	.L_loop
    bl	F_080A80C0
    ldr	r0, =SysState
    movs	r1, #242
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #0
    str	r1, [r0, #0]
    ldr	r0, =F_080C51C4 + 0x75
    bl	F_080E17E0
.L_skip_3:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
