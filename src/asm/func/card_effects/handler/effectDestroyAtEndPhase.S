.file "effectDestroyAtEndPhase.S"
.thumb
EffectDestroyAtEndPhase:
@ name: low confidence, shared by Swordsman from a Foreign Land; Zone Eater
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r4, =PlayerDuelData
    ldrh	r2, [r5, #6]
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #5
    beq	.L_skip
    cmp	r3, #5
    bgt	.L_skip_2
    cmp	r3, #0
    beq	.L_skip
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r3, #10
    bne	.L_skip_3
.L_skip:
    ldrh	r1, [r5, #6]
    movs	r0, #1
    bl	F_08022084
    ldr	r3, =PlayerDuelData
    ldrh	r2, [r5, #6]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r0, r1, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #6
    add	r1, #52
    movs	r0, #3
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #2
    orr	r0, r2
    cmp	r0, #0
    bne	.L_skip_3
    ldrh	r1, [r5, #6]
    movs	r0, #81
    movs	r2, #5
    bl	DrawDialogueNumber
.L_skip_3:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
