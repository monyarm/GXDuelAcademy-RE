.file "changeBattlePosition.S"
.thumb
ChangeBattlePosition:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r7, r0, #0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    lsl	r2, r2, #16
    lsr	r6, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	r8, r3
    movs	r0, #0
    mov	r9, r0
    movs	r1, #11
    str	r1, [sp, #0]
    ldr	r4, =Duelist
    movs	r3, #127
    add	r0, r5, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r4, r1, r4
    ldr	r0, [r4, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #57
    cmp	r7, #0
    beq	.L_skip_3
    ldr	r0, =0x00008039
.L_skip_3:
    add	r1, r5, #0
    add	r2, r6, #0
    bl	QueueActionParams
    cmp	r6, #0
    beq	.L_skip_4
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_5
    add	r0, r7, #0
    add	r1, r5, #0
    bl	QueueShowDeckTopCard
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r2, #9
    str	r2, [sp, #0]
.L_skip_6:
    cmp	r6, #0
    beq	.L_skip_4
    movs	r4, #0
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    blt	.L_skip_7
    movs	r4, #1
.L_skip_7:
    add	r0, r7, #0
    add	r1, r5, #0
    add	r2, r4, #0
    mov	r3, r8
    bl	F_08019BDC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
.L_skip_4:
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r6, #128
    add	r0, r5, #0
    and	r0, r6
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r4, r1, r3
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    mov	sl, r3
    cmp	r0, #0
    bge	.L_skip_8
    ldr	r0, =card_number_to_id
    ldrh	r2, [r4, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldr	r0, =CARD_CRASS_CLOWN
    ldrh	r1, [r1, #0]
    cmp	r1, r0
    beq	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    add	r0, r7, #0
    add	r1, r5, #0
    bl	CanActivateOutsideChain
    cmp	r0, #0
    beq	.L_skip_10
    ldr	r1, [r4, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r6, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    lsl	r0, r0, #31
    ldr	r2, [sp, #0]
    lsl	r1, r2, #25
    orr	r0, r1
    movs	r1, #255
    and	r1, r5
    movs	r2, #192
    lsl	r2, r2, #15
    orr	r1, r2
    orr	r0, r1
    add	r1, r5, #0
    bl	TryTriggerCardEffect
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r1, =card_number_to_id
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_TAINTED_WISDOM
    cmp	r1, r0
    beq	.L_skip_11
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #42
    cmp	r1, r0
    beq	.L_skip_11
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =CARD_ORD_4503
    cmp	r1, r0
    beq	.L_skip_11
    ldr	r0, =CARD_BLADE_RABBIT
    cmp	r1, r0
    bne	.L_skip_10
.L_skip_11:
    ldr	r0, =DuelState
    ldr	r2, [r0, #28]
    lsl	r2, r2, #15
    lsr	r1, r2, #24
    movs	r0, #127
    mov	r8, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r4, #128
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =DUELIST_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, sl
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    cmp	r0, #0
    bge	.L_skip_10
    add	r0, r7, #0
    add	r1, r5, #0
    bl	CanActivateOutsideChain
    cmp	r0, #0
    beq	.L_skip_10
    add	r0, r5, #0
    mov	r1, r8
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, sl
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    lsl	r0, r0, #31
    ldr	r2, [sp, #0]
    lsl	r1, r2, #25
    orr	r0, r1
    movs	r1, #255
    and	r1, r5
    movs	r2, #192
    lsl	r2, r2, #15
    orr	r1, r2
    orr	r0, r1
    add	r1, r5, #0
    bl	TryTriggerCardEffect
    movs	r0, #1
    mov	r9, r0
.L_skip_10:
    mov	r1, r9
    cmp	r1, #0
    bne	.L_skip_2
    ldr	r0, =Duelist
    ldr	r2, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    ldr	r1, [sp, #0]
    add	r2, r5, #0
    bl	TriggerCardEffectEvent
.L_skip_2:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
