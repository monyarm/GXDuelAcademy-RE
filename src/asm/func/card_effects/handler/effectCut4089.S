.file "effectCut4089.S"
.thumb
EffectCut4089:
@ used only by cut card 4089 (Castle of Dark Illusions); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, r6, lr}
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    ldrb	r2, [r1, #0]
    and	r0, r2
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, =0x0000803B
.L_skip_2:
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #14
    bl	QueueActionParams
    movs	r5, #0
.L_loop_2:
    movs	r4, #0
    add	r6, r5, #1
.L_loop:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	GetMonsterCardNumber
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r5, #0
    add	r1, r4, #0
    bl	IsMonsterFaceUp
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_08015A08
.L_skip_3:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    add	r5, r6, #0
    cmp	r5, #1
    ble	.L_loop_2
.L_skip:
    movs	r0, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
