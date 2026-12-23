.file "timedDuelRulesPopupSm.S"
.thumb
TimedDuelRulesPopupSm:
    push	{r4, r5, r6, lr}
    ldr	r4, =TimedDuelScreen
    ldrh	r5, [r4, #12]
    lsl	r6, r5, #22
    lsr	r0, r6, #28
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    ldr	r1, =REG_BLDCNT
    movs	r0, #247
    strh	r0, [r1, #0]
    ldr	r3, =REG_BLDY
    ldrh	r1, [r4, #14]
    add	r1, #1
    strh	r1, [r4, #14]
    ldr	r0, =0x0000FFFF
    add	r2, r0, #0
    add	r0, r1, #0
    and	r0, r2
    strh	r0, [r3, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    cmp	r1, #11
    bls	.L_skip_4
    lsr	r0, r6, #28
    add	r0, #1
    movs	r1, #15
    and	r0, r1
    lsl	r0, r0, #6
    ldr	r1, =~TimedDuelSelect_list_substep_MASK
    and	r1, r5
    orr	r1, r0
    strh	r1, [r4, #12]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r1, #176
    lsl	r1, r1, #4
    ldr	r2, =0x0000091E
    movs	r0, #0
    bl	DialogFormatSetup
    ldr	r0, =SysState
    movs	r1, #228
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =str_timed_duel_rules
    str	r0, [r1, #64]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r0, r1
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    bl	DialogUpdateAndCheckBusy
    cmp	r0, #0
    beq	.L_skip_4
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000F7FF
    and	r0, r1
.L_skip_7:
    strh	r0, [r2, #0]
    ldrh	r2, [r4, #12]
    lsl	r1, r2, #22
    lsr	r1, r1, #28
    add	r1, #1
    movs	r0, #15
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =~TimedDuelSelect_list_substep_MASK
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #12]
    b	.L_skip_4
    .ltorg
.L_skip_6:
    ldr	r6, =REG_BLDCNT
    movs	r0, #247
    strh	r0, [r6, #0]
    ldr	r3, =REG_BLDY
    ldrh	r1, [r4, #14]
    sub	r1, #1
    strh	r1, [r4, #14]
    ldr	r0, =0x0000FFFF
    add	r2, r0, #0
    add	r0, r1, #0
    and	r0, r2
    strh	r0, [r3, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    cmp	r1, #0
    bne	.L_skip_4
    strh	r1, [r6, #0]
    strh	r1, [r3, #0]
    ldr	r0, =~TimedDuelSelect_list_substep_MASK
    and	r0, r5
    strh	r0, [r4, #12]
    movs	r0, #33
    neg	r0, r0
    ldrb	r1, [r4, #11]
    and	r0, r1
    strb	r0, [r4, #11]
.L_skip_4:
    bl	F_080C9B28
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
