.file "conditionPaladinOfWhiteDragon.S"
.thumb
ConditionPaladinOfWhiteDragon:
    push	{r4, r5, lr}
    add	r4, r0, #0
    add	r3, r1, #0
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #17
    bne	.L_skip_2
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip:
    ldr	r0, =PlayerDuelData
    ldr	r1, =UnkRam_0202787E - PlayerDuelData
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    lsl	r1, r2, #30
    ldrb	r5, [r4, #0]
    lsl	r0, r5, #31
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    bne	.L_skip_2
    lsl	r0, r2, #27
    lsr	r0, r0, #29
    cmp	r0, #2
    beq	.L_skip_3
    cmp	r0, #4
    bne	.L_skip_2
.L_skip_3:
    add	r0, r4, #0
    add	r1, r3, #0
    bl	ConditionCanActivate
    cmp	r0, #0
    beq	.L_skip_2
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r0, r2, #24
    add	r2, r0, #0
    movs	r1, #3
    bl	F_08010814
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r1, #175
    lsl	r1, r1, #5
    movs	r2, #0
    bl	F_0805AEB0
    cmp	r0, #0
    bne	.L_loop
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
