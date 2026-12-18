.file "_F_080705A0.S"
.thumb
F_080705A0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #264
    add	r5, r0, #0
    ldr	r6, =PlayerDuelData
    ldr	r0, =0x0000566A
    add	r7, r6, r0
    ldrb	r1, [r7, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #0
    bne	.L_skip
    ldr	r2, =0x00001414
    mov	r8, r2
    movs	r1, #1
    add	r2, r1, #0
    lsl	r2, r5
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #14
    str	r0, [sp, #0]
    str	r1, [sp, #4]
    mov	r0, r8
    movs	r1, #255
    movs	r3, #1
    bl	ShowConfirmationPrompt
    cmp	r0, #0
    bne	.L_skip_2
.L_loop:
    ldr	r0, =0x00005669
    add	r1, r6, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_3
    .ltorg
.L_skip_2:
    cmp	r5, #0
    bne	.L_loop
    ldr	r4, =str_select_5_s_7_as_a_target
    mov	r0, r8
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    add	r0, sp, #8
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    add	r0, sp, #8
    bl	AskQuestion
    ldrb	r2, [r7, #0]
    lsl	r1, r2, #27
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #1
    movs	r0, #31
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r7, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r1, r5, #4
    movs	r0, #224
    lsl	r0, r1
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =0x00005668
    add	r0, r6, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_4
    movs	r1, #127
    and	r1, r4
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_4
    ldr	r3, =card_number_to_id
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r4, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r6
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_GRADIUS
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_4
    movs	r0, #1
    cmp	r5, #0
    beq	.L_skip_5
    ldr	r0, =0x00008001
.L_skip_5:
    add	r1, r4, #0
    bl	F_08022084
    movs	r2, #74
    cmp	r5, #0
    beq	.L_skip_6
    ldr	r2, =0x0000804A
.L_skip_6:
    ldr	r0, =DuelState
    ldr	r1, [r0, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    add	r0, r2, #0
    add	r2, r4, #0
    movs	r3, #3
    bl	DrawDialogueText
    movs	r0, #1
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_3:
    movs	r0, #0
.L_skip_7:
    add	sp, #264
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
