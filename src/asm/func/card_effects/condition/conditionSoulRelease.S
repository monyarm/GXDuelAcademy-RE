.file "conditionSoulRelease.S"
.thumb
ConditionSoulRelease:
    push	{lr}
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    bl	CanBanishFromGraveyard
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =Duelist
    ldr	r0, [r1, #28]
    movs	r2, #254
    lsl	r2, r2, #12
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r3, =DUELIST_SIZE + Duelist_hand_count_hi
    add	r0, r1, r3
    ldr	r0, [r0, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_4
.L_skip_3:
    movs	r0, #0
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return_2:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
