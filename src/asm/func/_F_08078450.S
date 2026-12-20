.file "_F_08078450.S"
.thumb
F_08078450:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r5, =DuelState
    ldr	r1, [r5, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #59
    movs	r2, #8
    bl	DrawDialogueNumber
    cmp	r4, #3
    bgt	.L_skip
    cmp	r4, #2
    blt	.L_skip
    ldr	r1, [r5, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    movs	r0, #0
    movs	r2, #0
    movs	r3, #0
    bl	ChangeBattlePosition
.L_skip:
    ldr	r1, =Duelist
    ldr	r0, =0x00005669
    add	r1, r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
