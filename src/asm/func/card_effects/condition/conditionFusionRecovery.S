.file "conditionFusionRecovery.S"
.thumb
ConditionFusionRecovery:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r4, r0, #0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =card_number_to_id
    mov	r9, r1
    ldr	r1, =Duelist
    mov	r8, r1
    ldrh	r1, [r4, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r7, #127
    add	r1, r7, #0
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r6, #128
    add	r1, r6, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r5, =DUELIST_SIZE
    mul	r1, r5
    add	r2, r2, r1
    add	r2, r8
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r9
    ldrh	r1, [r1, #0]
    movs	r2, #1
    bl	CountEffectCandidates
    cmp	r0, #0
    beq	.L_skip
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r3, r4, #23
    lsr	r2, r3, #24
    add	r1, r7, #0
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    add	r1, r6, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mul	r1, r5
    add	r2, r2, r1
    add	r2, r8
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r9
    ldrh	r1, [r1, #0]
    movs	r2, #2
    bl	CountEffectCandidates
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
