.file "selectTargetAssaultOnGhq.S"
.thumb
SelectTargetAssaultOnGhq:
@ name: low confidence, shared by #5152; Assault on GHQ
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r3, r0, r1
    ldr	r2, [r3, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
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
    movs	r0, #161
    lsl	r0, r0, #5
    cmp	r1, r0
    beq	.L_skip_4
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #20
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =CARD_ASSAULT_ON_GHQ
    cmp	r1, r0
    beq	.L_skip_8
    b	.L_skip_7
    .ltorg
.L_skip_6:
    ldr	r0, =str_select_1_of_your_monsters_to_remove
    bl	AskQuestion
    b	.L_skip_7
    .ltorg
.L_skip_4:
    ldr	r0, =str_select_1_of_your_monsters_to_recover
    bl	AskQuestion
    b	.L_skip_7
    .ltorg
.L_skip_8:
    ldr	r0, =str_select_monster_to_destroy
    bl	AskQuestion
.L_skip_7:
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r1, [pc, #48]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_9
    movs	r0, #240
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r5, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #1
    b	.L_return
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_9:
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r3, #0]
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
