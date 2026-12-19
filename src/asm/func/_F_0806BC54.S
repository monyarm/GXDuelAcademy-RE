.file "_F_0806BC54.S"
.thumb
F_0806BC54:
    push	{r4, r5, r6, lr}
    ldr	r6, =PlayerDuelData
    ldr	r0, =0x00005654
    add	r4, r6, r0
    ldrb	r0, [r4, #0]
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    ldr	r4, =DuelState
    ldr	r1, [r4, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    movs	r0, #2
    bl	F_08022084
    add	r3, r6, #0
    ldr	r0, [r4, #36]
    lsl	r0, r0, #13
    lsr	r2, r0, #24
    cmp	r2, #255
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    lsr	r0, r2, #7
    movs	r1, #1
    eor	r0, r1
    lsl	r0, r0, #7
    movs	r1, #127
    and	r2, r1
    add	r1, r0, #0
    orr	r1, r2
    b	.L_skip_5
    .ltorg
.L_skip:
    ldr	r2, =0x00005641
    add	r1, r6, r2
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    bl	F_080E5740
    movs	r1, #5
    bl	__modsi3
    add	r1, r0, #0
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    lsr	r0, r1, #31
    add	r0, r1, r0
    asr	r0, r0, #1
    lsl	r0, r0, #1
    ldr	r2, =0x00005644
    add	r1, r6, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    lsr	r0, r1, #31
    add	r0, r1, r0
    asr	r0, r0, #1
    lsl	r0, r0, #1
    ldr	r2, =0x00005644
    add	r1, r6, r2
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
.L_skip_8:
    ldr	r0, =PlayerDuelData
    ldr	r2, =UnkRam_020278A6 - PlayerDuelData
    add	r0, r0, r2
    strh	r1, [r0, #0]
    movs	r0, #2
    bl	F_08022084
    b	.L_skip_9
    .ltorg
.L_skip_6:
    ldr	r0, =str_select_1_of_the_5_cards
    bl	AskQuestion
    ldrb	r0, [r4, #0]
    add	r0, #1
    strb	r0, [r4, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r0, #6
    movs	r1, #0
    bl	ClearZoneEffects
    movs	r4, #0
    movs	r5, #1
    ldr	r0, =0x00005644
    add	r6, r6, r0
.L_loop:
    add	r0, r4, #0
    and	r0, r5
    cmp	r0, #0
    beq	.L_skip_10
    lsr	r0, r4, #31
    add	r0, r4, r0
    asr	r0, r0, #1
    lsl	r0, r0, #1
    add	r0, r0, r6
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    b	.L_skip_11
    .ltorg
.L_skip_10:
    lsr	r0, r4, #31
    add	r0, r4, r0
    asr	r0, r0, #1
    lsl	r0, r0, #1
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
.L_skip_11:
    add	r2, r0, #0
    cmp	r2, #255
    beq	.L_skip_12
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    sub	r0, r5, r0
    and	r0, r5
    lsl	r1, r0, #7
    movs	r0, #127
    and	r0, r2
    orr	r1, r0
    b	.L_skip_13
.L_skip_12:
    movs	r1, #255
.L_skip_13:
    add	r2, r1, #0
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    ldr	r4, =DuelState + 0x24
    movs	r0, #0
    movs	r1, #1
    add	r2, r4, #0
    movs	r3, #1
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
    ldr	r0, =PlayerDuelData
    ldr	r2, =0x00005654
    add	r0, r0, r2
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r1, #255
.L_skip_5:
    ldr	r2, =0x00005656
    add	r0, r3, r2
    strh	r1, [r0, #0]
.L_skip_9:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
