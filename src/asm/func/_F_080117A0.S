.file "_F_080117A0.S"
.thumb
F_080117A0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r2, r0, #0
    lsl	r1, r1, #24
    lsr	r7, r1, #24
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	sl, r0
    add	r6, r7, #0
    movs	r0, #127
    and	r6, r0
    ldr	r1, =PlayerDuelData
    mov	r8, r1
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    add	r5, r2, #0
    mul	r5, r3
    mov	r9, r5
    mov	r4, r9
    add	r4, r8
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r5, #63
    mov	ip, r5
    mov	r0, ip
    ldrb	r5, [r4, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r0, #126
    bhi	.L_return
    lsl	r0, r6, #2
    add	r0, r0, r6
    lsl	r0, r0, #4
    mov	r1, sl
    mul	r1, r3
    add	r0, r0, r1
    mov	r1, r8
    add	r5, r0, r1
    movs	r0, #1
    and	r2, r0
    lsl	r2, r2, #7
    movs	r0, #15
    orr	r2, r0
    lsl	r2, r2, #12
    ldr	r0, [r5, #48]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    orr	r0, r2
    str	r0, [r5, #48]
    ldrb	r2, [r4, #27]
    lsr	r1, r2, #7
    mov	r0, ip
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    lsl	r0, r0, #4
    ldr	r1, =0xFFFFF00F
    ldrh	r2, [r5, #50]
    and	r1, r2
    orr	r1, r0
    strh	r1, [r5, #50]
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    mov	r0, ip
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    add	r0, r9
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r8
    add	r0, r0, r1
    strb	r7, [r0, #0]
    ldrb	r3, [r4, #27]
    lsr	r0, r3, #7
    mov	r1, ip
    ldrb	r2, [r4, #28]
    and	r1, r2
    lsl	r1, r1, #1
    orr	r1, r0
    add	r1, #1
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    movs	r0, #1
    and	r2, r0
    lsl	r2, r2, #7
    movs	r0, #127
    and	r0, r3
    orr	r0, r2
    strb	r0, [r4, #27]
    lsr	r1, r1, #17
    mov	r0, ip
    and	r1, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r4, #28]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #28]
    add	r0, r7, #0
    bl	F_0800F174
    mov	r0, sl
    add	r1, r6, #0
    movs	r2, #1
    bl	F_0800E11C
    ldr	r1, =card_number_to_id
    ldrh	r0, [r5, #36]
    lsl	r2, r0, #17
    lsr	r0, r2, #16
    add	r0, r0, r1
    ldr	r1, =CARD_HOMUNCULUS_THE_ALCHEMIC_BEING
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_return
    ldr	r0, =card_stats
    lsr	r1, r2, #15
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    lsr	r0, r0, #29
    strh	r0, [r5, #56]
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
