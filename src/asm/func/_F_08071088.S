.file "_F_08071088.S"
.thumb
F_08071088:
    push	{r4, r5, r6, lr}
    sub	sp, #256
    ldr	r6, =PlayerDuelData
    ldr	r0, =0x0000566A
    add	r5, r6, r0
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r4, =str_select_5_s_7_to_offer
    ldr	r0, =CARD_LEVIA_DRAGON_DAEDALUS
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    ldrb	r2, [r5, #0]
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
    strb	r0, [r5, #0]
    movs	r0, #0
    b	.L_skip_3
    .ltorg
.L_skip_2:
    movs	r0, #240
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =0x00005668
    add	r0, r6, r1
    ldrb	r5, [r0, #0]
    cmp	r5, #255
    beq	.L_skip_4
    movs	r1, #127
    and	r1, r5
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_4
    ldr	r3, =card_number_to_id
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    movs	r4, #128
    lsr	r2, r5, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r6, r0, r6
    ldrh	r1, [r6, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_LEVIA_DRAGON_DAEDALUS
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_4
    add	r0, r5, #0
    movs	r1, #1
    movs	r2, #255
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, [r6, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r4, r0
    lsr	r0, r4, #7
    ldr	r1, =DuelState
    ldr	r2, [r1, #28]
    lsl	r2, r2, #15
    lsr	r2, r2, #24
    add	r1, r5, #0
    bl	F_080184EC
    movs	r0, #1
    b	.L_skip_3
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_skip_3:
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
