.file "selectTargetAttribute.S"
.thumb
SelectTargetAttribute:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r4, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_5
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
    ldr	r3, =card_number_to_id
    ldr	r0, =Duelist
    mov	r8, r0
    ldrh	r1, [r4, #0]
    lsl	r5, r1, #23
    lsr	r1, r5, #24
    movs	r0, #127
    mov	ip, r0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r6, =DUELIST_SIZE
    mul	r0, r6
    add	r1, r1, r0
    add	r1, r8
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DNA_TRANSPLANT
    cmp	r1, r0
    beq	.L_skip_6
    ldr	r0, =CARD_HOMUNCULUS_THE_ALCHEMIC_BEING
    cmp	r1, r0
    beq	.L_skip_7
    b	.L_skip_8
    .ltorg
.L_skip_6:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    movs	r1, #12
    movs	r2, #255
    movs	r3, #0
    bl	SetTargetSelectRequest
    b	.L_skip_8
.L_skip_7:
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    lsr	r2, r5, #24
    mov	r1, ip
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r5, #24
    add	r1, r7, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mul	r1, r6
    add	r2, r2, r1
    add	r2, r8
    add	r2, #48
    ldrb	r2, [r2, #0]
    lsr	r3, r2, #5
    movs	r1, #12
    movs	r2, #255
    bl	SetTargetSelectRequest
.L_skip_8:
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_5:
    ldr	r0, [pc, #20]
    ldr	r1, =0x00005656
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r0, r4, #0
    bl	AddEffectTarget
.L_return_2:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    movs	r2, #80
    lsl	r2, r0, #8
    .ltorg
