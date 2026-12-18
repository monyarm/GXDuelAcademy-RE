.file "_F_080118D0.S"
.thumb
F_080118D0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r3, #128
    add	r1, r0, #0
    and	r1, r3
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    movs	r4, #127
    add	r6, r0, #0
    and	r6, r4
    ldr	r5, =PlayerDuelData
    lsl	r2, r6, #2
    add	r2, r2, r6
    lsl	r2, r2, #4
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    add	r0, r1, #0
    mul	r0, r7
    add	r2, r2, r0
    add	r2, r2, r5
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r1, r0, #24
    and	r3, r1
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    mov	r8, r3
    add	r0, r1, #0
    add	r1, r4, #0
    and	r1, r0
    ldrh	r2, [r2, #50]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    and	r4, r0
    mov	ip, r5
    cmp	r1, #15
    bne	.L_skip
    mov	r3, r8
    mul	r3, r7
    add	r2, r3, r5
    ldrb	r0, [r2, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    sub	r0, #1
    lsl	r6, r6, #24
    str	r6, [sp, #0]
    cmp	r4, r0
    bge	.L_skip_2
    mov	sl, r7
    add	r5, r3, #0
    add	r6, r2, #0
    ldr	r7, =UnkRam_02024A74
    add	r0, r5, r7
    add	r3, r4, r0
    ldr	r0, =0xFFFFF00F
    mov	r9, r0
.L_loop:
    add	r0, r5, #1
    add	r0, r4, r0
    ldr	r1, =UnkRam_02024A74
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    strb	r1, [r3, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r7, sl
    mul	r7, r0
    add	r0, r7, #0
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r2, r2, r0
    movs	r0, #255
    add	r1, r4, #0
    and	r1, r0
    lsl	r1, r1, #4
    mov	r0, r9
    ldrh	r7, [r2, #50]
    and	r0, r7
    orr	r0, r1
    strh	r0, [r2, #50]
    add	r3, #1
    add	r4, #1
    ldrb	r0, [r6, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r6, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    sub	r0, #1
    cmp	r4, r0
    blt	.L_loop
.L_skip_2:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r3, r8
    mul	r3, r0
    add	r3, ip
    ldrb	r4, [r3, #27]
    lsr	r0, r4, #7
    movs	r5, #63
    add	r1, r5, #0
    ldrb	r7, [r3, #28]
    and	r1, r7
    lsl	r1, r1, #1
    orr	r1, r0
    sub	r1, #1
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    movs	r0, #1
    and	r2, r0
    lsl	r2, r2, #7
    movs	r0, #127
    and	r0, r4
    orr	r0, r2
    strb	r0, [r3, #27]
    lsr	r1, r1, #17
    and	r1, r5
    movs	r0, #64
    neg	r0, r0
    add	r2, r7, #0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #28]
    ldr	r5, [sp, #0]
    lsr	r0, r5, #24
.L_skip:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
