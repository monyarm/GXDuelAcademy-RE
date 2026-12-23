.file "selectTargetScrollOfBewitchment.S"
.thumb
SelectTargetScrollOfBewitchment:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r6, r0, r1
    ldr	r2, [r6, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip_24
    cmp	r0, #1
    bgt	.L_skip_25
    cmp	r0, #0
    beq	.L_skip_26
    b	.L_skip_27
    .ltorg
.L_skip_25:
    cmp	r0, #2
    beq	.L_skip_28
    b	.L_skip_27
.L_skip_26:
    ldr	r0, =str_select_monster_to_equip
    bl	AskQuestion
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
    b	.L_skip_29
    .ltorg
.L_skip_24:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_30
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r6, #0]
.L_loop_4:
    movs	r0, #0
    b	.L_return_3
    .ltorg
.L_skip_30:
    ldr	r0, [pc, #64]
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_loop_4
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    bl	CanTargetEquip
    cmp	r0, #0
    beq	.L_skip_31
    add	r0, r4, #0
    add	r1, r5, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_loop_4
    ldr	r2, [r6, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_loop_4
    .hword 0x0000
    lsl	r0, r4, #3
    lsl	r0, r4, #3
    .ltorg
.L_skip_31:
    movs	r0, #3
    bl	PlaySfx
    b	.L_loop_4
.L_skip_28:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r2, [r4, #9]
    ldr	r5, =Duelist
    movs	r1, #127
    and	r1, r2
    lsl	r3, r1, #2
    add	r3, r3, r1
    lsl	r3, r3, #4
    movs	r1, #128
    and	r1, r2
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r4, =DUELIST_SIZE
    mul	r1, r4
    add	r3, r3, r1
    add	r3, r3, r5
    add	r3, #48
    ldrb	r3, [r3, #0]
    lsr	r3, r3, #5
    movs	r1, #12
    bl	SetTargetSelectRequest
.L_skip_29:
    ldr	r2, [r6, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_loop_4
    .ltorg
.L_skip_27:
    ldr	r0, [pc, #20]
    ldr	r1, =0x00005656
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r0, r4, #0
    bl	AddEffectTarget
    movs	r0, #1
.L_return_3:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    movs	r2, #80
    lsl	r2, r0, #8
    .ltorg
