.file "effectDestroySpellTrapTarget.S"
.thumb
EffectDestroySpellTrapTarget:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ARMED_NINJA
    add	r4, r3, #0
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =CARD_ORD_4090
    cmp	r1, r0
    beq	.L_skip_3
    add	r0, #140
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =CARD_DE_SPELL
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r0, =0x000016B8
.L_skip_5:
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    movs	r0, #15
    ldrb	r1, [r6, #8]
    and	r0, r1
    cmp	r0, #1
    beq	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    ldrb	r5, [r6, #9]
    movs	r3, #127
    add	r0, r5, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #5
    beq	.L_skip_7
    cmp	r3, #5
    bgt	.L_skip_8
    cmp	r3, #0
    beq	.L_skip_7
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    cmp	r3, #10
    bne	.L_skip_2
.L_skip_7:
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    add	r4, r1, #0
    add	r4, #51
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_9
    add	r0, r6, #0
    add	r1, r5, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r2, r2, #24
    add	r1, r5, #0
    bl	F_080184C0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    movs	r7, #1
    add	r0, r7, #0
    ldrb	r1, [r6, #0]
    and	r0, r1
    movs	r1, #58
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r1, =0x0000803A
.L_skip_10:
    add	r0, r1, #0
    add	r1, r5, #0
    bl	F_08022084
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    bl	F_0801AB04
    movs	r0, #16
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
    add	r0, r6, #0
    add	r1, r5, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_11
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
    lsr	r2, r2, #24
    add	r1, r5, #0
    bl	F_080184C0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r0, #17
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    add	r0, r7, #0
    ldrb	r6, [r6, #0]
    and	r0, r6
    movs	r1, #58
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r1, =0x0000803A
.L_skip_12:
    add	r0, r1, #0
    add	r1, r5, #0
    bl	F_08022084
.L_skip_2:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
