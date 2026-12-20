.file "effectStopDefense.S"
.thumb
EffectStopDefense:
    push	{r4, r5, lr}
    add	r5, r0, #0
    movs	r0, #8
    ldrb	r1, [r5, #2]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #15
    ldrb	r1, [r5, #8]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    ldrb	r4, [r5, #9]
    add	r0, r4, #0
    bl	F_0806149C
    cmp	r0, #0
    bne	.L_skip
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CanTargetDefenseMonster
    cmp	r0, #0
    beq	.L_skip
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_2
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ChangeBattlePosition
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    add	r1, r4, #0
    movs	r2, #1
    movs	r3, #1
    bl	ChangeBattlePosition
.L_skip_3:
    movs	r0, #1
    ldrb	r5, [r5, #0]
    and	r0, r5
    movs	r1, #3
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r1, =0x00008003
.L_skip_4:
    add	r0, r1, #0
    add	r1, r4, #0
    bl	QueueActionParam
.L_skip:
    movs	r0, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
