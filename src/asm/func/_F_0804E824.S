.file "_F_0804E824.S"
.thumb
    push	{r4, r5, r6, lr}
    sub	sp, #256
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    sub	r0, #124
    cmp	r0, #4
    bls	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case_5:
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    bl	F_08018850
    movs	r4, #0
    ldr	r6, =TargetSelect
.L_loop:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #11
    mul	r0, r1
    add	r0, r4, r0
    add	r0, r0, r6
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_4
    add	r0, r5, #0
    bl	F_0802CCD4
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_5
.L_skip_4:
    add	r4, #1
    cmp	r4, #10
    ble	.L_loop
    ldr	r0, =str_there_is_no_card_that_can_be_the_target
    bl	AskQuestion
    movs	r0, #1
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    movs	r0, #210
    lsl	r0, r0, #16
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    add	r4, r6, #0
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0802CCD4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_8
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #58
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r1, =0x0000803A
.L_skip_9:
    add	r0, r1, #0
    add	r1, r4, #0
    movs	r2, #0
    bl	DrawDialogueNumber
    strb	r6, [r5, #9]
    movs	r0, #126
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_skip_7
.L_case_3:
    ldr	r4, =str_you_will_see_the_details_of_the_card_5_s_2
    ldr	r3, =PlayerDuelData
    ldrb	r2, [r5, #9]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    movs	r0, #125
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldrb	r0, [r5, #9]
    bl	F_0800BB3C
    movs	r0, #124
    b	.L_skip_6
.L_case:
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r2, #58
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r2, =0x0000803A
.L_skip_10:
    ldrb	r1, [r5, #9]
    add	r0, r2, #0
    movs	r2, #0
    bl	DrawDialogueNumber
    movs	r0, #10
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r0, =str_select_face_down_card_on_your_opponent_s
    bl	AskQuestion
.L_skip_7:
    movs	r0, #127
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_6:
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_11
    bl	CleanupCardActions
    ldrb	r1, [r4, #8]
    lsl	r0, r1, #28
    movs	r5, #0
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r7, =PlayerDuelData
    movs	r6, #127
.L_loop_2:
    add	r0, r4, #0
    add	r0, #9
    add	r0, r0, r5
    ldrb	r3, [r0, #0]
    add	r0, r3, #0
    and	r0, r6
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    cmp	r0, #13
    bne	.L_skip_13
    ldrb	r0, [r4, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r0, #4
    orr	r1, r0
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r3, #0
    bl	SendCardToGraveyard
.L_skip_13:
    add	r5, #1
    ldrb	r1, [r4, #8]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_12:
    bl	ProcessCardActions
.L_skip_11:
    movs	r0, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
