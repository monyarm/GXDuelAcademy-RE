.file "conditionPayLp.S"
.thumb
ConditionPayLp:
@ name: low confidence, shared by #5535; Chaos Emperor Dragon - Envoy of the End; Final Countdown; System Down
    push	{r4, r5, r6, lr}
    add	r5, r0, #0
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldrh	r0, [r5, #0]
    lsl	r6, r0, #23
    lsr	r1, r6, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_FINAL_COUNTDOWN
    cmp	r1, r0
    beq	.L_skip
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #253
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =CARD_CHAOS_EMPEROR_DRAGON_ENVOY_OF_THE_END
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r0, =CARD_SYSTEM_DOWN
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r1, r5, #23
    lsr	r1, r1, #24
    movs	r2, #250
    lsl	r2, r2, #2
    b	.L_skip_6
.L_skip_5:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    lsr	r1, r6, #24
    movs	r2, #250
    lsl	r2, r2, #2
    bl	CanPayLifePoints
    cmp	r0, #0
    beq	.L_skip_4
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    bl	CanBanishFromGraveyard
    b	.L_skip_7
.L_skip:
    ldrb	r5, [r5, #0]
    lsl	r0, r5, #31
    lsr	r0, r0, #31
    lsr	r1, r6, #24
    movs	r2, #250
    lsl	r2, r2, #3
.L_skip_6:
    bl	CanPayLifePoints
.L_skip_7:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
