.file "effectSparkGun.S"
.thumb
EffectSparkGun:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    movs	r0, #30
    ldrb	r2, [r4, #1]
    and	r0, r2
    cmp	r0, #12
    bne	.L_skip_21
    movs	r6, #15
    ldrb	r0, [r4, #8]
    and	r6, r0
    cmp	r6, #1
    bne	.L_skip_22
    ldrb	r5, [r4, #9]
    add	r0, r4, #0
    add	r1, r5, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_22
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r5, #0
    movs	r2, #0
    movs	r3, #0
    bl	ChangeBattlePosition
    ldr	r3, =Duelist
    ldrh	r2, [r4, #0]
    lsl	r5, r2, #23
    lsr	r1, r5, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #58
    ldrb	r1, [r1, #0]
    cmp	r1, #1
    bhi	.L_skip_23
    ldrb	r4, [r4, #0]
    and	r6, r4
    movs	r0, #64
    cmp	r6, #0
    beq	.L_skip_24
    ldr	r0, =0x00008040
.L_skip_24:
    lsr	r1, r5, #24
    bl	QueueActionParam
    b	.L_skip_22
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_23:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    lsr	r1, r5, #24
    add	r2, r1, #0
    bl	DestroyCard
.L_skip_22:
    movs	r0, #0
    b	.L_return_2
.L_skip_21:
    add	r0, r4, #0
    bl	EffectEquip
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
