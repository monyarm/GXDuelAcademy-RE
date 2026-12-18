.file "selectTargetHarpiesHuntingGround.S"
.thumb
SelectTargetHarpiesHuntingGround:
    push	{lr}
    add	r2, r0, #0
    movs	r0, #30
    ldrb	r3, [r2, #1]
    and	r0, r3
    cmp	r0, #12
    bne	.L_skip
    add	r0, r2, #0
    bl	SelectTargetSpellTrap
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
