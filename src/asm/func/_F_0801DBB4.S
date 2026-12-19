.file "_F_0801DBB4.S"
.thumb
F_0801DBB4:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =UnkRam_020214E0
    ldrh	r1, [r0, #2]
    add	r6, r0, #0
    cmp	r1, #0
    beq	.L_skip
    ldr	r5, =PlayerDuelData
    movs	r0, #128
    lsl	r0, r0, #8
    ldrh	r1, [r6, #0]
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    movs	r0, #0
    cmp	r3, #0
    beq	.L_skip_2
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
.L_skip_2:
    add	r0, r0, r5
    ldr	r4, =0x00002AA6
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #29
    ldrh	r2, [r6, #4]
    cmp	r0, r2
    bge	.L_skip_3
    movs	r1, #0
    cmp	r3, #0
    beq	.L_skip_4
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
.L_skip_4:
    add	r1, r1, r5
    add	r1, r1, r4
    movs	r0, #7
    and	r2, r0
    lsl	r2, r2, #1
    movs	r0, #15
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r3, =PlayerDuelData
    ldr	r7, =UnkRam_0202787E - PlayerDuelData
    add	r5, r3, r7
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #30
    lsr	r0, r1, #31
    ldr	r4, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r0, r0, r3
    ldr	r2, =0x00002AA6
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #29
    cmp	r0, #0
    beq	.L_skip_6
    lsr	r0, r1, #31
    add	r2, r0, #0
    mul	r2, r4
    add	r2, r2, r3
    mul	r0, r4
    add	r0, r0, r3
    ldr	r7, =0x00002AA6
    add	r0, r0, r7
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #28
    lsr	r1, r1, #29
    sub	r1, #1
    add	r0, r7, #0
    add	r2, r2, r0
    movs	r0, #7
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #15
    neg	r0, r0
    ldrb	r7, [r2, #0]
    and	r0, r7
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_6:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r3
    ldr	r2, =0x00002AEE
    add	r1, r1, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r7, [r1, #0]
    and	r0, r7
    strb	r0, [r1, #0]
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #30
    lsr	r0, r0, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r3
    add	r1, r1, r2
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
.L_skip_5:
    strb	r0, [r1, #0]
.L_skip_3:
    movs	r3, #145
    lsl	r3, r3, #4
    add	r1, r6, r3
    movs	r0, #33
    neg	r0, r0
    ldrb	r7, [r1, #0]
    and	r0, r7
    strb	r0, [r1, #0]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
