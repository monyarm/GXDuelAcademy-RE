.file "setPlayerRankBits.S"
.thumb
SetPlayerRankBits:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    cmp	r1, #1
    bne	.L_skip
    cmp	r6, #10
    bls	.L_skip
    movs	r0, #0
    bl	SetPlayerDormFlags
.L_skip:
    cmp	r6, #2
    bhi	.L_skip_2
    movs	r0, #13
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_2
    ldr	r3, =BaseMemoryAddr
    ldr	r0, =0x00004D7C
    add	r5, r3, r0
    movs	r0, #1
    ldrb	r1, [r5, #0]
    orr	r1, r0
    ldr	r2, =0x00004D88
    add	r4, r3, r2
    ldrb	r2, [r4, #0]
    orr	r0, r2
    movs	r2, #4
    orr	r1, r2
    strb	r1, [r5, #0]
    orr	r0, r2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r3, =BaseMemoryAddr
    ldr	r0, =0x00004D7C
    add	r5, r3, r0
    movs	r0, #2
    neg	r0, r0
    add	r1, r0, #0
    ldrb	r2, [r5, #0]
    and	r1, r2
    ldr	r2, =0x00004D88
    add	r4, r3, r2
    ldrb	r2, [r4, #0]
    and	r0, r2
    movs	r2, #5
    neg	r2, r2
    and	r1, r2
    strb	r1, [r5, #0]
    and	r0, r2
.L_skip_3:
    strb	r0, [r4, #0]
    ldr	r0, =0x00004CE8
    add	r2, r3, r0
    movs	r0, #15
    and	r6, r0
    lsl	r1, r6, #2
    movs	r0, #61
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    bl	F_080E6EF8
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
