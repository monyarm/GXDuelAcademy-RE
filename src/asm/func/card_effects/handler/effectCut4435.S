.file "effectCut4435.S"
.thumb
EffectCut4435:
@ used only by cut card 4435 (Goddess of Whim); names from the Konami card id (YGOPRODeck)
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r0, #8
    ldrb	r1, [r4, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =EffectContext
    ldr	r3, =EffectContext_handler_step
    add	r0, r0, r3
    ldrb	r3, [r0, #0]
    cmp	r3, #127
    beq	.L_skip_2
    cmp	r3, #128
    bne	.L_skip
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r2, #60
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r2, =0x0000803C
.L_skip_3:
    ldrh	r3, [r4, #0]
    lsl	r1, r3, #23
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #14
    bl	QueueActionParams
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r1, #21
    movs	r2, #0
    movs	r3, #0
    bl	SetTargetSelectRequest
    movs	r0, #127
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r5, =Duelist
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r1, r2, #24
    and	r1, r3
    lsl	r3, r1, #2
    add	r3, r3, r1
    lsl	r3, r3, #4
    lsr	r4, r2, #24
    movs	r1, #128
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r4, =DUELIST_SIZE
    mul	r1, r4
    add	r3, r3, r1
    add	r3, r3, r5
    ldrh	r3, [r3, #36]
    lsl	r1, r3, #17
    lsr	r1, r1, #17
    lsr	r2, r2, #24
    ldr	r3, =UnkRam_020278A6 - Duelist
    add	r5, r5, r3
    ldrb	r5, [r5, #0]
    lsl	r3, r5, #8
    movs	r4, #4
    orr	r3, r4
    bl	F_0801A5BC
    movs	r0, #10
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
