.file "effectThunderDragon.S"
.thumb
EffectThunderDragon:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #256
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r4, =EffectContext
    ldr	r3, =0x000007C6
    add	r2, r4, r3
    ldrb	r0, [r2, #0]
    cmp	r0, #127
    beq	.L_skip_3
    cmp	r0, #127
    bgt	.L_skip_4
    cmp	r0, #126
    beq	.L_skip_5
    b	.L_skip_2
    .ltorg
.L_skip_4:
    cmp	r0, #128
    beq	.L_skip_6
    b	.L_skip_2
.L_skip_6:
    ldr	r1, =UnkRam_020204C7 - EffectContext
    add	r0, r4, r1
    movs	r1, #2
    strb	r1, [r0, #0]
    ldrb	r0, [r2, #0]
    sub	r0, #1
    strb	r0, [r2, #0]
.L_skip_3:
    movs	r4, #0
    ldr	r1, =PlayerDuelData
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldr	r3, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r3
    add	r0, r0, r1
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    mov	ip, r1
    mov	r8, r2
    cmp	r4, r0
    bge	.L_skip_7
    mov	r7, ip
    mov	r0, r8
    lsl	r2, r0, #31
    add	r6, r3, #0
    ldr	r1, =card_number_to_id
    mov	sl, r1
    ldr	r3, =0x0000114F
    mov	r9, r3
.L_loop:
    lsr	r0, r2, #31
    mul	r0, r6
    add	r0, r4, r0
    ldr	r3, =UnkRam_02024AF4 - PlayerDuelData
    add	r1, r7, r3
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r1, #127
    and	r1, r3
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r3, #7
    mul	r1, r6
    add	r0, r0, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_skip_8
    strb	r3, [r5, #9]
    ldr	r1, =EffectContext
    ldr	r2, =UnkRam_020204C7 - EffectContext
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #2
    bne	.L_skip_9
    ldr	r0, =PromptState
    ldr	r3, =PromptState_unk_816_0
    add	r0, r0, r3
    movs	r1, #1
    strh	r1, [r0, #0]
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    add	r0, r3, #0
    bl	GetCardName
    add	r2, r0, #0
    mov	r0, sp
    ldr	r1, =str_will_you_add_5_s_7_to_your_hand_from_the
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
.L_skip_10:
    movs	r0, #126
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    add	r4, #1
    lsr	r0, r2, #31
    mul	r0, r6
    add	r0, ip
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip_7:
    movs	r0, #1
    mov	r1, r8
    and	r0, r1
    b	.L_skip_12
.L_skip_5:
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_816_0
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_13
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldrb	r1, [r5, #9]
    ldrh	r3, [r5, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	F_08018570
    ldr	r0, =0x000007C7
    add	r1, r4, r0
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_13
    movs	r0, #127
    b	.L_skip_11
    .ltorg
.L_skip_13:
    movs	r0, #1
    ldrb	r5, [r5, #0]
    and	r0, r5
.L_skip_12:
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_14
    ldr	r1, =0x00008024
.L_skip_14:
    add	r0, r1, #0
    bl	F_080220D4
    movs	r0, #100
    b	.L_skip_11
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_11:
    add	sp, #256
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
