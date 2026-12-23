.file "effectAbsorbMonster.S"
.thumb
EffectAbsorbMonster:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r0, #0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	F_08011120
    mov	r9, r0
    movs	r0, #8
    ldrb	r2, [r4, #2]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldrh	r3, [r4, #0]
    lsl	r0, r3, #23
    lsr	r0, r0, #24
    bl	F_08018850
    ldrb	r1, [r4, #9]
    add	r0, r4, #0
    bl	CanTargetOpponentMonster
    cmp	r0, #0
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    movs	r0, #1
    neg	r0, r0
    cmp	r9, r0
    bne	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    ldr	r0, =Duelist
    mov	r8, r0
    ldrh	r1, [r4, #0]
    lsl	r3, r1, #23
    lsr	r1, r3, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =DUELIST_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r8
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_5
    bl	CleanupCardActions
    ldrb	r0, [r4, #9]
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #65
    orr	r1, r2
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    lsr	r1, r3, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r8
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    bl	CleanupCardActions
    ldrb	r0, [r4, #9]
    ldrb	r3, [r4, #0]
    lsl	r1, r3, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #65
    orr	r1, r2
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    b	.L_skip_2
.L_skip_6:
    bl	CleanupCardActions
    ldrb	r0, [r4, #9]
    ldrh	r1, [r4, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    movs	r1, #0
    bl	SendCardToGraveyard
    bl	ProcessCardActions
    ldrb	r0, [r4, #9]
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #15
    movs	r2, #63
    mov	r3, r9
    and	r2, r3
    lsl	r2, r2, #4
    movs	r3, #160
    lsl	r3, r3, #5
    orr	r2, r3
    orr	r1, r2
    add	r2, r0, #0
    and	r2, r5
    lsl	r3, r2, #2
    add	r3, r3, r2
    lsl	r3, r3, #4
    add	r2, r0, #0
    and	r2, r7
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    mul	r2, r6
    add	r3, r3, r2
    add	r3, r8
    add	r3, #51
    ldrb	r3, [r3, #0]
    lsl	r2, r3, #27
    movs	r5, #1
    lsr	r2, r2, #31
    lsl	r2, r2, #3
    orr	r1, r2
    bl	F_080188AC
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r1, [r4, #9]
    ldrh	r3, [r4, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    movs	r3, #6
    bl	QueueLinkCardOrZone
    add	r0, r5, #0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r2, #1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r2, =0x00008001
.L_skip_7:
    ldrb	r1, [r4, #9]
    add	r0, r2, #0
    bl	QueueActionParam
    ldrb	r2, [r4, #0]
    and	r5, r2
    movs	r0, #1
    cmp	r5, #0
    beq	.L_skip_8
    ldr	r0, =0x00008001
.L_skip_8:
    ldrh	r4, [r4, #0]
    lsl	r1, r4, #23
    lsr	r1, r1, #24
    bl	QueueActionParam
.L_skip_2:
    movs	r0, #0
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
