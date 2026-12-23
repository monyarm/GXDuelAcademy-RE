.file "selectTargetTwoTributes.S"
.thumb
SelectTargetTwoTributes:
@ name: low confidence, shared by Amazon Archer; Hysteric Fairy
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r5, r0, r1
    ldr	r2, [r5, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip_16
    cmp	r0, #1
    bgt	.L_skip_17
    cmp	r0, #0
    beq	.L_skip_18
    b	.L_skip_19
    .ltorg
.L_skip_17:
    cmp	r0, #2
    beq	.L_skip_20
    cmp	r0, #3
    beq	.L_skip_21
    b	.L_skip_19
.L_skip_18:
    ldr	r0, =str_select_your_monster_to_offer
    bl	AskQuestion
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
.L_loop_2:
    ldr	r2, [r5, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_22
.L_loop_3:
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r5, #0]
    b	.L_skip_19
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_22:
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    bne	.L_loop_2
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r0, =str_select_another_monster_to_offer
    bl	AskQuestion
    b	.L_loop_2
    .ltorg
.L_skip_21:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop_3
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    ldrb	r0, [r4, #9]
    cmp	r1, r0
    beq	.L_skip_23
    add	r0, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_23
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_23:
    movs	r0, #3
    bl	PlaySfx
.L_skip_19:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
