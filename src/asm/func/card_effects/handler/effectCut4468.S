.file "effectCut4468.S"
.thumb
EffectCut4468:
@ used only by cut card 4468 (The Immortal of Thunder); names from the Konami card id (YGOPRODeck)
    push	{r4, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldrb	r1, [r4, #1]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #3
    beq	.L_skip_2
    cmp	r0, #4
    bne	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00001388
    bl	InflictDamage
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r2, #60
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =0x0000803C
.L_skip_3:
    ldrh	r4, [r4, #0]
    lsl	r1, r4, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #14
    bl	DrawDialogueNumber
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00000BB8
    bl	GainLifePoints
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =0x0000803B
.L_skip_4:
    ldrh	r4, [r4, #0]
    lsl	r1, r4, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #14
    bl	DrawDialogueNumber
.L_skip:
    movs	r0, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
