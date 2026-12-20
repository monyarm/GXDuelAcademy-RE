.file "conditionMetamorphosis.S"
.thumb
ConditionMetamorphosis:
    push	{r4, r5, lr}
    sub	sp, #12
    add	r4, r0, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    beq	.L_skip
    bl	F_0802D130
    cmp	r0, #0
    bne	.L_skip_2
    b	.L_skip
.L_loop:
    movs	r0, #1
    b	.L_skip_3
.L_skip_2:
    movs	r5, #0
.L_loop_2:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    bl	GetMonsterCardNumber
    ldr	r1, =card_total_number
    ldrh	r1, [r1, #0]
    cmp	r0, r1
    bgt	.L_skip_4
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    bl	GetMonsterCardNumber
    cmp	r0, #0
    beq	.L_skip_4
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    mov	r2, sp
    movs	r3, #16
    bl	F_080159B8
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    mov	r1, sp
    ldrb	r2, [r1, #3]
    lsl	r2, r2, #28
    lsr	r2, r2, #28
    ldr	r1, =0x000015A3
    bl	CountEffectCandidates
    cmp	r0, #0
    bgt	.L_loop
.L_skip_4:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_2
.L_skip:
    movs	r0, #0
.L_skip_3:
    add	sp, #12
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
