.file "effectCutTargetCannotAttack.S"
.thumb
EffectCutTargetCannotAttack:
@ used only by cut cards 4736 (Dark-Eyes Illusionist), 4746 (Invitation to a Dark Sleep); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, lr}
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
    ldrb	r1, [r4, #9]
    add	r0, r4, #0
    bl	CanTargetOpponentMonster
    cmp	r0, #0
    beq	.L_skip
    add	r0, r5, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =0x00008001
.L_skip_2:
    ldrh	r0, [r4, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    bl	QueueActionParam
    add	r0, r5, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =0x00008001
.L_skip_3:
    ldrb	r1, [r4, #9]
    add	r0, r2, #0
    bl	QueueActionParam
    ldrb	r2, [r4, #0]
    and	r5, r2
    movs	r0, #74
    cmp	r5, #0
    beq	.L_skip_4
    ldr	r0, =0x0000804A
.L_skip_4:
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    ldrb	r2, [r4, #9]
    movs	r3, #3
    bl	DrawDialogueText
.L_skip:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
