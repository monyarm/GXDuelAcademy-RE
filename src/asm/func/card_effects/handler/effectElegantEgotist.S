.file "effectElegantEgotist.S"
.thumb
EffectElegantEgotist:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #128
    bne	.L_skip
    add	r0, r5, #0
    movs	r1, #0
    bl	ConditionElegantEgotist
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #15
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip_2
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    ble	.L_skip_2
    ldrb	r7, [r5, #9]
    movs	r0, #4
    mov	ip, r0
    ldr	r3, =PlayerDuelData
    movs	r1, #127
    mov	r8, r1
    add	r0, r7, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r7, #0
    and	r0, r4
    lsr	r0, r0, #7
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #48]
    lsl	r6, r0, #12
    lsr	r0, r6, #24
    and	r4, r0
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r2, r4, #7
    lsr	r0, r0, #31
    add	r4, r1, #0
    add	r5, r3, #0
    cmp	r2, r0
    bne	.L_skip
    lsr	r0, r6, #24
    mov	r1, r8
    and	r1, r0
    cmp	r1, #12
    beq	.L_skip_3
    cmp	r1, #15
    bne	.L_skip
.L_skip_3:
    ldr	r3, =card_number_to_id
    movs	r0, #127
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r7
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_HARPIE_LADY_SISTERS
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_4
    movs	r0, #1
    mov	r1, ip
    orr	r1, r0
    mov	ip, r1
.L_skip_4:
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r7, #0
    movs	r2, #1
    mov	r3, ip
    bl	RecordMonsterSet
.L_skip_2:
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
