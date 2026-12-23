.file "conditionGrayWing.S"
.thumb
ConditionGrayWing:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    movs	r1, #14
    bl	TestCardFlagAt
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    ldr	r7, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r7, r1
    ldrb	r2, [r0, #0]
    lsl	r0, r2, #30
    ldrb	r1, [r4, #0]
    lsl	r5, r1, #31
    lsr	r0, r0, #31
    lsr	r1, r5, #31
    cmp	r0, r1
    bne	.L_skip_2
    movs	r0, #28
    and	r0, r2
    cmp	r0, #8
    bne	.L_skip_2
    lsr	r0, r5, #31
    ldr	r6, =DUELIST_SIZE
    add	r1, r0, #0
    mul	r1, r6
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #0
    beq	.L_skip_2
    ldrh	r4, [r4, #0]
    lsl	r3, r4, #23
    lsr	r1, r3, #24
    movs	r0, #127
    mov	ip, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r4, #128
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r7
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    lsr	r0, r5, #31
    lsl	r0, r0, #7
    and	r0, r4
    cmp	r1, r0
    bne	.L_skip_2
    add	r1, r2, #0
    mov	r0, ip
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r1, r7
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #31
    b	.L_return_2
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
