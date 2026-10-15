.file "_F_08049B04.S"
.thumb
    push	{lr}
    add	r2, r0, #0
    add	r3, r1, #0
    movs	r0, #8
    ldrb	r1, [r2, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r0, [r2, #0]
    movs	r1, #252
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_2
    add	r0, r2, #0
    add	r1, r3, #0
    bl	F_0803A48C
    b	.L_skip_3
.L_skip_2:
    add	r0, r2, #0
    add	r1, r3, #0
    bl	F_08045DBC
.L_skip_3:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #256
    add	r4, r0, #0
    add	r3, r1, #0
    ldr	r5, =EffectContext
    ldr	r0, =0x000007C6
    add	r2, r5, r0
    ldrb	r0, [r2, #0]
    cmp	r0, #127
    beq	.L_skip_4
    cmp	r0, #127
    bgt	.L_skip_5
    cmp	r0, #126
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_8
    .ltorg
.L_skip_5:
    cmp	r0, #128
    beq	.L_skip_9
    b	.L_skip_8
.L_skip_9:
    ldr	r1, =0x000007C7
    add	r0, r5, r1
    movs	r1, #0
    strb	r1, [r0, #0]
    ldrb	r0, [r2, #0]
    sub	r0, #1
    strb	r0, [r2, #0]
.L_skip_4:
    add	r0, r4, #0
    add	r1, r3, #0
    bl	F_080317F8
    cmp	r0, #0
    bne	.L_skip_10
    b	.L_skip_8
.L_skip_10:
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldrb	r5, [r4, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    ldr	r7, =0x00002B08
    add	r1, r0, #0
    mul	r1, r7
    add	r1, r1, r3
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    mov	r9, r3
    add	r4, r5, #0
    cmp	r6, r0
    bge	.L_skip_11
    ldr	r1, =EffectContext
    mov	r8, r1
    mov	ip, r9
    ldr	r2, =card_number_to_id
    mov	sl, r2
.L_loop:
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =0x00002824
    add	r1, ip
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    movs	r1, #249
    lsl	r1, r1, #3
    add	r1, r8
    strb	r0, [r1, #0]
    movs	r3, #127
    ldrb	r2, [r1, #0]
    add	r0, r2, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r2, r0
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    add	r0, r2, #0
    mul	r0, r7
    add	r1, r1, r0
    add	r1, ip
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000016FD
    cmp	r1, r0
    bne	.L_skip_12
    movs	r2, #1
    add	r0, r2, #0
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_13
    ldr	r2, =UnkRam_020204C7
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    bne	.L_skip_14
    add	r0, r1, #0
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    ldr	r1, =str_will_you_special_summon_5_s_7_to_the_fie
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskYesOrNoQuestion
    b	.L_skip_15
    .ltorg
.L_skip_14:
    ldr	r0, =str_will_you_special_summon_another_monster
    bl	AskYesOrNoQuestion
    b	.L_skip_15
    .ltorg
.L_skip_12:
    add	r6, #1
    add	r5, r4, #0
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    add	r1, r0, #0
    mul	r1, r7
    add	r1, r9
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r6, r0
    blt	.L_loop
.L_skip_11:
    movs	r0, #1
    and	r0, r4
    cmp	r0, #0
    bne	.L_skip_16
    ldr	r0, =str_there_is_no_card_you_can_special_summon
    bl	AskQuestion
.L_skip_16:
    movs	r0, #10
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =PromptState
    ldr	r1, =0x00000816
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_8
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r2, #249
    lsl	r2, r2, #3
    add	r1, r5, r2
    ldrb	r1, [r1, #0]
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSet
    ldr	r0, =0x000007C7
    add	r1, r5, r0
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    movs	r0, #127
    b	.L_skip_17
    .ltorg
.L_skip_13:
    ldr	r0, =PromptState
    ldr	r1, =0x00000816
    add	r0, r0, r1
    strh	r2, [r0, #0]
.L_skip_15:
    movs	r0, #126
    b	.L_skip_17
    .ltorg
.L_skip_8:
    movs	r0, #0
.L_skip_17:
    add	sp, #256
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r6, r0, #0
    bl	CleanupCardActions
    movs	r1, #0
    ldr	r0, =PlayerDuelData
    mov	r8, r0
.L_loop_3:
    add	r7, r1, #1
    movs	r0, #11
    mul	r1, r0
    ldr	r0, =0x00005610
    add	r0, r8
    add	r4, r1, r0
    movs	r5, #10
.L_loop_2:
    ldrb	r3, [r4, #0]
    cmp	r3, #255
    beq	.L_skip_18
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    cmp	r3, r0
    beq	.L_skip_18
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #65
    orr	r1, r0
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_18:
    add	r4, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_2
    add	r1, r7, #0
    cmp	r1, #1
    ble	.L_loop_3
    bl	ProcessCardActions
    movs	r0, #0
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
