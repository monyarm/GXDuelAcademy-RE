.file "effectCut4839.S"
.thumb
EffectCut4839:
@ used only by cut card 4839 (Two-Pronged Attack); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldrb	r1, [r5, #8]
    movs	r0, #15
    and	r0, r1
    cmp	r0, #3
    bne	.L_skip
    lsl	r0, r1, #28
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip_2
.L_loop:
    add	r0, r5, #0
    add	r0, #9
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    movs	r1, #0
    bl	GetMonsterCardNumber
    cmp	r0, #0
    beq	.L_skip
    add	r4, #1
    ldrb	r1, [r5, #8]
    lsl	r0, r1, #28
    lsr	r0, r0, #28
    cmp	r4, r0
    blt	.L_loop
.L_skip_2:
    lsl	r0, r1, #28
    movs	r4, #0
    cmp	r0, #0
    beq	.L_skip
    add	r1, r0, #0
.L_loop_2:
    add	r4, #1
    lsr	r0, r1, #28
    cmp	r4, r0
    blt	.L_loop_2
.L_skip:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
