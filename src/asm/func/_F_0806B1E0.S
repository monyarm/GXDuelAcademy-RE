.file "_F_0806B1E0.S"
.thumb
F_0806B1E0:
    push	{r4, r5, r6, lr}
    sub	sp, #128
    add	r6, r0, #0
    ldr	r4, =PlayerDuelData
    ldr	r0, =0x00005654
    add	r5, r4, r0
    ldrb	r0, [r5, #0]
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    ldr	r1, =str_select_card_in_the_list_and_remove_6_d_7
    ldr	r2, =0x00005644
    add	r0, r4, r2
    ldrh	r2, [r0, #0]
    mov	r0, sp
    bl	F_080E1FF0
    mov	r0, sp
    bl	AskQuestion
    b	.L_skip_6
    .ltorg
.L_skip:
    movs	r0, #6
    movs	r1, #0
    bl	ClearZoneEffects
    movs	r5, #0
    movs	r0, #11
    mul	r6, r0
.L_loop:
    add	r0, r5, r6
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_7
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_7
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r4
    add	r0, #59
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_7
    add	r0, r3, #0
    bl	RemoveCardFromEffectRegister
.L_skip_7:
    add	r5, #1
    cmp	r5, #9
    ble	.L_loop
    ldr	r5, =PlayerDuelData
    ldr	r1, =0x00005644
    add	r0, r5, r1
    ldrh	r1, [r0, #0]
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    add	r2, r4, #0
    movs	r3, #9
    bl	InitEffectDialogue
    add	r2, r4, #0
    sub	r2, #36
    movs	r0, #63
    ldrb	r1, [r2, #31]
    and	r0, r1
    strb	r0, [r2, #31]
    sub	r4, #4
    movs	r0, #4
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r2, =0x00005654
    add	r5, r5, r2
.L_skip_6:
    ldrb	r0, [r5, #0]
    add	r0, #1
    strb	r0, [r5, #0]
    movs	r0, #0
    b	.L_skip_8
    .ltorg
.L_skip_5:
    movs	r5, #0
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r5, r0
    bge	.L_skip_9
    ldr	r0, =DuelState
    add	r4, r0, #0
    add	r4, #36
.L_loop_2:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #24
    ldrh	r2, [r4, #2]
    lsr	r1, r2, #5
    bl	F_08019718
    add	r4, #4
    add	r5, #1
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #21
    lsr	r0, r0, #22
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_9:
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005654
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    movs	r0, #0
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_skip_8:
    add	sp, #128
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r5, r0, #0
    lsl	r1, r1, #16
    cmp	r1, #0
    bne	.L_skip_10
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r5, #0
    mul	r1, r0
    add	r1, r1, r2
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    movs	r1, #0
    mov	ip, r1
    movs	r7, #0
    ldr	r4, =PlayerDuelData
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    add	r3, r5, #0
    mul	r3, r6
    add	r0, r3, r4
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    mov	r9, r4
    cmp	ip, r1
    bge	.L_skip_11
    ldr	r0, =card_stats
    mov	r8, r0
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r0, r4, r1
    add	r3, r3, r0
.L_loop_3:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_12
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r6
    add	r0, r0, r1
    add	r0, r0, r4
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    add	r0, r8
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_12
    movs	r0, #1
    add	ip, r0
.L_skip_12:
    add	r3, #1
    add	r7, #1
    mov	r4, r9
    ldr	r6, =PLAYER_DUEL_DATA_SIZE
    add	r0, r5, #0
    mul	r0, r6
    add	r0, r0, r4
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r7, r1
    blt	.L_loop_3
.L_skip_11:
    mov	r0, ip
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
