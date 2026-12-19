.file "_F_0806C28C.S"
.thumb
F_0806C28C:
    push	{r4, lr}
    ldr	r0, =MonsterRecord
    mov	ip, r0
    ldrb	r2, [r0, #2]
    add	r0, r2, #0
    mov	r3, ip
    cmp	r0, #255
    beq	.L_skip
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    movs	r1, #1
    eor	r0, r1
    lsl	r0, r0, #7
    movs	r1, #127
    and	r1, r2
    orr	r0, r1
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #255
.L_skip_2:
    mov	r1, ip
    strb	r0, [r1, #2]
    movs	r0, #2
    neg	r0, r0
    ldrb	r4, [r3, #3]
    and	r0, r4
    strb	r0, [r3, #3]
    add	r2, r3, #0
    add	r2, #94
    ldr	r0, =0xFFFFE03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    add	r1, r3, #0
    add	r1, #95
    movs	r0, #31
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    add	r1, #1
    movs	r0, #16
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    ldr	r0, =0xFFFFF00F
    ldrh	r4, [r1, #0]
    and	r0, r4
    strh	r0, [r1, #0]
    ldr	r0, [r3, #96]
    ldr	r1, =~MonsterRecord_unk_60_12_MASK
    and	r0, r1
    str	r0, [r3, #96]
    movs	r0, #1
    ldrb	r1, [r2, #0]
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    cmp	r0, #8
    bgt	.L_return
    cmp	r0, #7
    blt	.L_return
    ldrh	r2, [r3, #4]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #4]
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
