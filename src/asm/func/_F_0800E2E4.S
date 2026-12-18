.file "_F_0800E2E4.S"
.thumb
F_0800E2E4:
    push	{r4, r5, r6, lr}
    sub	sp, #12
    add	r3, r0, #0
    ldr	r6, =PlayerDuelData
    movs	r0, #127
    and	r0, r3
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r3
    asr	r0, r0, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r4, r2, r0
    add	r5, r4, r6
    add	r0, r5, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #31
    cmp	r0, #0
    bne	.L_skip
    add	r1, r5, #0
    add	r1, #58
    strb	r0, [r1, #0]
    add	r1, #1
    strb	r0, [r1, #0]
.L_skip:
    lsl	r0, r3, #24
    lsr	r0, r0, #24
    mov	r1, sp
    movs	r2, #31
    bl	F_08012460
    add	r0, r6, #0
    add	r0, #40
    add	r0, r4, r0
    ldr	r1, [sp, #4]
    str	r1, [r0, #0]
    add	r0, r6, #0
    add	r0, #44
    add	r0, r4, r0
    ldr	r1, [sp, #8]
    str	r1, [r0, #0]
    mov	r0, sp
    ldrb	r1, [r0, #3]
    lsl	r1, r1, #28
    add	r2, r5, #0
    add	r2, #49
    lsr	r1, r1, #28
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    mov	r0, sp
    ldrb	r1, [r0, #2]
    lsl	r1, r1, #27
    add	r3, r5, #0
    add	r3, #48
    lsr	r1, r1, #27
    movs	r0, #32
    neg	r0, r0
    ldrb	r2, [r3, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    mov	r1, sp
    ldrb	r1, [r1, #2]
    lsr	r1, r1, #5
    lsl	r1, r1, #5
    movs	r2, #31
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    add	sp, #12
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
