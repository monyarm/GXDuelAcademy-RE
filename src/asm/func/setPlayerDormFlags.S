.file "setPlayerDormFlags.S"
.thumb
SetPlayerDormFlags:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r7, r0, #0
    cmp	r7, #1
    beq	.L_skip
    cmp	r7, #1
    bcs	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    cmp	r7, #2
    beq	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    movs	r0, #63
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
    ldr	r2, =BaseMemoryAddr
    ldr	r0, =0x00004DB8
    add	r3, r2, r0
    movs	r0, #1
    ldrb	r1, [r3, #0]
    orr	r1, r0
    strb	r1, [r3, #0]
    ldr	r1, =0x00004DC4
    add	r2, r2, r1
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    movs	r0, #63
    bl	F_080E6A4C
.L_skip_6:
    ldr	r3, =BaseMemoryAddr
    ldr	r4, =0x00004EC0
    add	r2, r3, r4
    movs	r1, #1
    ldrb	r0, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r6, =0x00004EC4
    add	r2, r3, r6
    ldrb	r0, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =0x00004EC8
    add	r0, r3, r2
    ldrb	r4, [r0, #0]
    orr	r1, r4
    strb	r1, [r0, #0]
    add	r6, #36
    add	r2, r3, r6
    movs	r1, #2
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r4, [r2, #0]
    and	r0, r4
    strb	r0, [r2, #0]
    add	r6, #4
    add	r2, r3, r6
    add	r0, r1, #0
    ldrb	r4, [r2, #0]
    and	r0, r4
    strb	r0, [r2, #0]
    sub	r6, #16
    add	r2, r3, r6
    add	r0, r1, #0
    ldrb	r4, [r2, #0]
    and	r0, r4
    strb	r0, [r2, #0]
    add	r6, #4
    add	r2, r3, r6
    add	r0, r1, #0
    ldrb	r4, [r2, #0]
    and	r0, r4
    strb	r0, [r2, #0]
    ldr	r6, =0x00006178
    add	r3, r3, r6
    movs	r0, #7
    ldrh	r2, [r3, #0]
    and	r0, r2
    strh	r0, [r3, #0]
    ldrb	r4, [r3, #0]
    and	r1, r4
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #64
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_8
    ldr	r4, =BaseMemoryAddr
    ldr	r6, =0x00004D94
    add	r1, r4, r6
    movs	r5, #1
    ldrb	r0, [r1, #0]
    orr	r0, r5
    strb	r0, [r1, #0]
    ldr	r0, =0x00004DA0
    add	r1, r4, r0
    ldrb	r0, [r1, #0]
    orr	r0, r5
    strb	r0, [r1, #0]
    ldr	r2, =0x00004DAC
    add	r1, r4, r2
    ldrb	r0, [r1, #0]
    orr	r0, r5
    strb	r0, [r1, #0]
    movs	r0, #31
    movs	r1, #30
    movs	r2, #1
    movs	r3, #1
    bl	F_080E6CF8
    ldr	r3, =0x00004D70
    add	r2, r4, r3
    ldrb	r1, [r2, #0]
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    ldr	r6, =0x00003844
    add	r0, r4, r6
    ldr	r0, [r0, #0]
    cmp	r0, #61
    bls	.L_skip_9
    add	r0, r1, #0
    orr	r0, r5
    strb	r0, [r2, #0]
.L_skip_9:
    movs	r0, #64
    bl	F_080E6A4C
.L_skip_8:
    ldr	r4, =BaseMemoryAddr
    ldr	r0, =0x00004ED8
    add	r0, r0, r4
    mov	r8, r0
    movs	r0, #1
    mov	r1, r8
    ldrb	r2, [r1, #0]
    orr	r2, r0
    ldr	r3, =0x00004EDC
    add	r5, r4, r3
    ldrb	r3, [r5, #0]
    orr	r3, r0
    ldr	r6, =0x00004EE0
    add	r6, r6, r4
    mov	ip, r6
    ldrb	r1, [r6, #0]
    orr	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r2, r1
    mov	r6, r8
    strb	r2, [r6, #0]
    and	r3, r1
    strb	r3, [r5, #0]
    and	r0, r1
    mov	r1, ip
    strb	r0, [r1, #0]
    ldr	r3, =0x00004EE8
    add	r2, r4, r3
    movs	r1, #2
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r6, [r2, #0]
    and	r0, r6
    strb	r0, [r2, #0]
    ldr	r0, =0x00004EEC
    add	r2, r4, r0
    add	r0, r1, #0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldr	r6, =0x00004EC4
    add	r2, r4, r6
    add	r0, r1, #0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    add	r6, #4
    add	r2, r4, r6
    add	r0, r1, #0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldr	r6, =0x00006178
    add	r4, r4, r6
    movs	r0, #7
    ldrh	r2, [r4, #0]
    and	r0, r2
    strh	r0, [r4, #0]
    ldrb	r3, [r4, #0]
    and	r1, r3
    strb	r1, [r4, #0]
    b	.L_skip_5
    .ltorg
.L_skip_3:
    ldr	r2, =BaseMemoryAddr
    ldr	r4, =0x00004CE8
    add	r1, r2, r4
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r6, =0x00006178
    add	r2, r2, r6
    movs	r0, #7
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    ldrb	r3, [r2, #0]
    orr	r0, r3
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #65
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_10
    movs	r0, #65
    bl	F_080E6A4C
.L_skip_10:
    ldr	r3, =BaseMemoryAddr
    ldr	r4, =0x00004EE4
    add	r2, r3, r4
    movs	r1, #1
    ldrb	r0, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r6, =0x00004EE8
    add	r2, r3, r6
    ldrb	r0, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =0x00004EEC
    add	r0, r3, r2
    ldrb	r4, [r0, #0]
    orr	r1, r4
    strb	r1, [r0, #0]
    sub	r6, #12
    add	r2, r3, r6
    movs	r1, #2
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r4, [r2, #0]
    and	r0, r4
    strb	r0, [r2, #0]
    add	r6, #4
    add	r2, r3, r6
    add	r0, r1, #0
    ldrb	r4, [r2, #0]
    and	r0, r4
    strb	r0, [r2, #0]
    sub	r6, #28
    add	r2, r3, r6
    add	r0, r1, #0
    ldrb	r4, [r2, #0]
    and	r0, r4
    strb	r0, [r2, #0]
    add	r6, #4
    add	r3, r3, r6
    ldrb	r0, [r3, #0]
    and	r1, r0
.L_skip_7:
    strb	r1, [r3, #0]
.L_skip_5:
    ldr	r1, =BaseMemoryAddr
    ldr	r2, =0x00004CE8
    add	r1, r1, r2
    movs	r0, #3
    and	r7, r0
    movs	r0, #4
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    orr	r0, r7
    strb	r0, [r1, #0]
    bl	F_080E6EF8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
