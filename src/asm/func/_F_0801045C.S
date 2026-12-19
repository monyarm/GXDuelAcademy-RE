.file "_F_0801045C.S"
.thumb
F_0801045C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r5, r0, #0
    lsl	r5, r5, #24
    lsr	r5, r5, #24
    movs	r4, #128
    and	r4, r5
    lsl	r4, r4, #24
    lsr	r4, r4, #31
    movs	r6, #127
    and	r6, r5
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r4, #0
    mul	r1, r0
    mov	r8, r1
    add	r1, r9
    mov	sl, r1
    mov	r7, sl
    add	r7, #32
    add	r0, r5, #0
    bl	F_0800F174
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #14
    bl	F_0800E11C
    mov	r2, sl
    ldrb	r2, [r2, #31]
    lsr	r1, r2, #3
    movs	r0, #3
    ldrb	r2, [r7, #0]
    and	r0, r2
    lsl	r0, r0, #5
    orr	r0, r1
    add	r0, r8
    ldr	r1, =UnkRam_02024C74 - PlayerDuelData
    add	r1, r9
    add	r0, r0, r1
    strb	r5, [r0, #0]
    lsl	r0, r6, #2
    add	r0, r0, r6
    lsl	r0, r0, #4
    add	r0, r8
    mov	r1, r9
    add	r5, r0, r1
    lsl	r4, r4, #7
    movs	r0, #14
    orr	r4, r0
    lsl	r4, r4, #12
    ldr	r0, [r5, #48]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    orr	r0, r4
    str	r0, [r5, #48]
    mov	r2, sl
    ldrb	r2, [r2, #31]
    lsr	r1, r2, #3
    movs	r0, #3
    ldrb	r2, [r7, #0]
    and	r0, r2
    lsl	r0, r0, #5
    orr	r0, r1
    lsl	r0, r0, #4
    ldr	r1, =0xFFFFF00F
    ldrh	r2, [r5, #50]
    and	r1, r2
    orr	r1, r0
    strh	r1, [r5, #50]
    mov	r0, sl
    ldrb	r3, [r0, #31]
    lsr	r0, r3, #3
    movs	r1, #3
    ldrb	r2, [r7, #0]
    and	r1, r2
    lsl	r1, r1, #5
    orr	r1, r0
    add	r1, #1
    movs	r2, #31
    and	r2, r1
    lsl	r2, r2, #3
    movs	r0, #7
    and	r0, r3
    orr	r0, r2
    mov	r2, sl
    strb	r0, [r2, #31]
    lsr	r1, r1, #5
    movs	r0, #3
    and	r1, r0
    sub	r0, #7
    ldrb	r2, [r7, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r7, #0]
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
