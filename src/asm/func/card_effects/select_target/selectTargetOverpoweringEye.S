.file "selectTargetOverpoweringEye.S"
.thumb
SelectTargetOverpoweringEye:
    push	{r4, r5, r6, lr}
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
    movs	r5, #16
    neg	r5, r5
    add	r0, r5, #0
    ldrb	r2, [r4, #8]
    and	r0, r2
    strb	r0, [r4, #8]
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    movs	r2, #1
    neg	r2, r2
    add	r0, r4, #0
    movs	r1, #1
    bl	F_08072AD8
    add	r1, r0, #0
    add	r0, r5, #0
    ldrb	r2, [r4, #8]
    and	r0, r2
    strb	r0, [r4, #8]
    cmp	r1, #255
    beq	.L_skip_7
    add	r0, r4, #0
    bl	SelectEffectTarget
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r5, #0
    ldr	r6, =TargetSelect
.L_loop:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    movs	r1, #11
    mul	r0, r1
    add	r0, r5, r0
    add	r0, r0, r6
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_8
    add	r0, r4, #0
    bl	CanTargetOverpoweringEye
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_9
.L_skip_8:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    b	.L_skip_7
    .ltorg
.L_skip_5:
    ldr	r3, =CanTargetOverpoweringEye+1
    add	r0, r4, #0
    movs	r1, #224
    movs	r2, #0
    bl	F_080516E8
    cmp	r0, #0
    bne	.L_skip_7
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_9:
    ldr	r0, =str_select_1_monster_as_a_target
    bl	AskQuestion
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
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
.L_skip_7:
    movs	r0, #1
.L_return_2:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
