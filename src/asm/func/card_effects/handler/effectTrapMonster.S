.file "effectTrapMonster.S"
.thumb
EffectTrapMonster:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    add	r6, r0, #0
    movs	r0, #8
    ldrb	r2, [r6, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r4, =0x000007C6
    add	r0, r0, r4
    ldrb	r4, [r0, #0]
    cmp	r4, #5
    beq	.L_skip_3
    cmp	r4, #128
    beq	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    add	r0, r6, #0
    bl	ConditionOnSummon
    cmp	r0, #0
    bne	.L_skip_5
    movs	r0, #5
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    ldrh	r3, [r6, #0]
    lsl	r5, r3, #23
    lsr	r1, r5, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    add	r0, r4, #0
    and	r0, r2
    lsr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mov	ip, r2
    mov	r2, ip
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r8
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r7, #0
    and	r1, r0
    cmp	r1, #5
    bne	.L_skip_2
    ldr	r2, =card_number_to_id
    lsr	r1, r5, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r0, r5, #24
    and	r4, r0
    lsr	r0, r4, #7
    mov	r4, ip
    mul	r4, r0
    add	r0, r4, #0
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_METAL_REFLECT_SLIME
    cmp	r1, r0
    beq	.L_skip_7
    cmp	r1, r0
    bgt	.L_skip_8
    ldr	r0, =CARD_EMBODIMENT_OF_APOPHIS
    cmp	r1, r0
    beq	.L_skip_9
    b	.L_skip_3
    .ltorg
.L_skip_8:
    ldr	r0, =CARD_ORD_5935
    cmp	r1, r0
    beq	.L_skip_7
    add	r0, #218
    cmp	r1, r0
    beq	.L_skip_7
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    lsr	r1, r5, #24
    movs	r2, #1
    movs	r3, #4
    bl	RecordMonsterSet
    movs	r0, #10
    b	.L_skip_6
.L_skip_7:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    lsl	r1, r3, #23
    lsr	r1, r1, #24
    movs	r2, #4
    str	r2, [sp, #0]
    movs	r2, #1
    movs	r3, #1
    bl	RecordMonsterSummon
    movs	r0, #10
    b	.L_skip_6
.L_skip_3:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r6, #0]
    lsl	r5, r0, #23
    lsr	r1, r5, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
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
    ldr	r1, =CARD_RED_GADGET_STRONGHOLD
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_2
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    lsr	r1, r5, #24
    add	r2, r1, #0
    bl	F_080184C0
.L_skip_2:
    movs	r0, #0
.L_skip_6:
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
