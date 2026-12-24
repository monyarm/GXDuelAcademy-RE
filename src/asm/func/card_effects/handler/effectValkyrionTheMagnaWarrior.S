.file "effectValkyrionTheMagnaWarrior.S"
.thumb
EffectValkyrionTheMagnaWarrior:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r6, r0, #0
    add	r7, r1, #0
    movs	r0, #8
    ldrb	r1, [r6, #2]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r5, r0, #24
    cmp	r5, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r2, =EffectContext
    mov	r8, r2
    ldr	r4, =EffectContext_handler_step
    add	r4, r8
    ldrb	r0, [r4, #0]
    cmp	r0, #127
    beq	.L_skip_3
    cmp	r0, #128
    bne	.L_skip_2
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #2
    ble	.L_skip_2
    add	r0, r6, #0
    add	r1, r7, #0
    bl	GraveyardHasMagnetWarriors
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =EffectContext_handler_counter
    add	r0, r8
    strb	r5, [r0, #0]
    ldrb	r0, [r4, #0]
    sub	r0, #1
    strb	r0, [r4, #0]
.L_skip_3:
    movs	r7, #0
    ldr	r1, =Duelist
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r3, =DUELIST_SIZE
    mul	r0, r3
    add	r0, r0, r1
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r7, r0
    bge	.L_skip_2
    mov	r9, r1
    ldr	r0, =card_number_to_id
    mov	sl, r0
    ldr	r1, =EffectContext + EffectContext_handler_counter
    mov	r8, r1
.L_loop:
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    mul	r0, r3
    add	r0, r7, r0
    ldr	r1, =Duelist_graveyard
    add	r1, r9
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r1, #127
    and	r1, r5
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r5, #7
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r4, [r0, #0]
    mov	r2, r8
    ldrb	r0, [r2, #0]
    str	r3, [sp, #0]
    bl	F_0806FA18
    ldr	r3, [sp, #0]
    cmp	r4, r0
    bne	.L_skip_4
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    movs	r3, #0
    mov	r1, r8
    ldrb	r1, [r1, #0]
    cmp	r1, #1
    bls	.L_skip_5
    movs	r3, #16
.L_skip_5:
    add	r1, r5, #0
    movs	r2, #1
    bl	RecordSpecialSummonAskPosition
    mov	r2, r8
    ldrb	r0, [r2, #0]
    add	r0, #1
    strb	r0, [r2, #0]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #2
    bls	.L_skip_6
    movs	r0, #126
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    add	r7, #1
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    mul	r0, r3
    add	r0, r9
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r7, r0
    blt	.L_loop
    b	.L_skip_2
.L_skip_6:
    movs	r0, #127
    b	.L_skip_7
.L_skip_2:
    movs	r0, #0
.L_skip_7:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
