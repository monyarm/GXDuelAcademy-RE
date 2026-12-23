.file "conditionMaryokutai.S"
.thumb
ConditionMaryokutai:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	r8, r0
    add	r2, r1, #0
    ldr	r5, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    mov	r3, r8
    ldrb	r3, [r3, #0]
    lsl	r0, r3, #31
    lsr	r1, r1, #31
    lsr	r0, r0, #31
    cmp	r1, r0
    beq	.L_skip
    cmp	r2, #0
    beq	.L_skip
    ldr	r4, =card_stats
    mov	ip, r4
    ldrh	r2, [r2, #0]
    lsl	r4, r2, #23
    lsr	r1, r4, #24
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =DUELIST_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #15
    add	r0, ip
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip
    lsr	r1, r4, #24
    add	r0, r3, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r4, #24
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    ldr	r1, =card_number_to_id
    add	r0, r0, r1
    ldr	r1, =CARD_ORD_5246
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip
    mov	r3, r8
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    lsr	r0, r2, #24
    add	r2, r0, #0
    movs	r1, #3
    bl	CanTributeCard
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
