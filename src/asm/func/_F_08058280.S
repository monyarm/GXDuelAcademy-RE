.file "_F_08058280.S"
.thumb
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldr	r2, [r4, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldr	r0, =str_select_1_card_on_opponent_s_field_to_ret
    bl	AskQuestion
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r4, #0]
    b	.L_skip_2
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_3:
    movs	r0, #254
    lsl	r0, r0, #16
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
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
    bl	F_08051680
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
    bl	F_0802CAAC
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
    ldr	r3, =F_0802CAAC+1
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
