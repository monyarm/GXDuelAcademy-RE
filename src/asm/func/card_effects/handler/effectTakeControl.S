.file "effectTakeControl.S"
.thumb
EffectTakeControl:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r5, #15
    ldrb	r2, [r4, #8]
    and	r5, r2
    cmp	r5, #1
    bne	.L_skip
    ldrb	r0, [r4, #9]
    ldr	r6, =PlayerDuelData
    bl	F_0806149C
    cmp	r0, #0
    bne	.L_skip
    ldrb	r0, [r4, #9]
    movs	r1, #0
    bl	F_0801A8A4
    cmp	r0, #0
    beq	.L_skip
    ldrb	r0, [r4, #0]
    and	r5, r0
    movs	r0, #59
    cmp	r5, #0
    beq	.L_skip_2
    ldr	r0, =0x0000803B
.L_skip_2:
    ldrb	r1, [r4, #9]
    movs	r2, #21
    bl	DrawDialogueNumber
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    ldrb	r2, [r4, #9]
    movs	r3, #4
    bl	F_0801A5BC
    ldr	r3, =card_number_to_id
    ldrh	r4, [r4, #0]
    lsl	r4, r4, #23
    lsr	r1, r4, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_RESHEF_THE_DARK_BEING
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip
    lsr	r0, r4, #24
    bl	F_08018850
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
