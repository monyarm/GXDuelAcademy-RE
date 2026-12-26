.file "offerPasswordCard.S"
.thumb
OfferPasswordCard:
    push	{r4, r5, r6, lr}
    ldr	r4, =0xFFFFF7FC
    add	sp, r4
    movs	r6, #0
    ldr	r4, =ScreenWork
    ldrb	r3, [r4, #19]
    lsr	r1, r3, #4
    movs	r5, #15
    add	r0, r5, #0
    ldrb	r2, [r4, #20]
    and	r0, r2
    lsl	r0, r0, #4
    orr	r0, r1
    add	r1, r0, #0
    cmp	r1, #1
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r1, #1
    bgt	.L_skip_3
    cmp	r1, #0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r1, #2
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    b	.L_skip_5
.L_skip_4:
    ldrh	r0, [r4, #22]
    add	r1, r0, #1
    strh	r1, [r4, #22]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #24
    bls	.L_skip_8
    ldr	r0, =SaveData
    ldr	r1, =DuelPoints - SaveData
    add	r0, r0, r1
    ldr	r2, [r4, #12]
    ldr	r0, [r0, #0]
    cmp	r2, r0
    bhi	.L_skip_9
    strh	r6, [r4, #22]
    bl	F_080D64DC
    ldrh	r0, [r4, #10]
    bl	DrawPasswordCardDetails
    ldrb	r3, [r4, #19]
    lsr	r0, r3, #4
    add	r1, r5, #0
    ldrb	r2, [r4, #20]
    and	r1, r2
    lsl	r1, r1, #4
    orr	r1, r0
    add	r1, #1
    add	r2, r1, #0
    and	r2, r5
    lsl	r2, r2, #4
    add	r0, r5, #0
    and	r0, r3
    orr	r0, r2
    strb	r0, [r4, #19]
    lsr	r1, r1, #4
    and	r1, r5
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r4, #20]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #20]
    b	.L_skip_5
    .ltorg
.L_skip_9:
    ldr	r1, =str_you_need_6_d_7_dp_to_acquire_this_card
    add	r0, sp, #4
    bl	ReplaceNumberInTemplate
    ldr	r0, =PasswordTextBox
    ldr	r1, =PasswordTextCanvas
    movs	r2, #176
    lsl	r2, r2, #2
    movs	r3, #2
    str	r3, [sp, #0]
    movs	r3, #15
    bl	InitTextBox
    ldr	r0, =0x000A0014
    movs	r1, #0
    add	r2, sp, #4
    bl	ShowTextBoxFitted
    add	r0, r5, #0
    ldrb	r1, [r4, #19]
    and	r0, r1
    strb	r0, [r4, #19]
    movs	r2, #16
    neg	r2, r2
    add	r0, r2, #0
    ldrb	r1, [r4, #20]
    and	r0, r1
    strb	r0, [r4, #20]
    ldr	r0, =0xFFFFF00F
    ldrh	r1, [r4, #18]
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strh	r0, [r4, #18]
    movs	r0, #32
    ldrb	r1, [r4, #16]
    orr	r0, r1
    strb	r0, [r4, #16]
    ldrb	r0, [r4, #17]
    and	r2, r0
    movs	r0, #2
    orr	r2, r0
    strb	r2, [r4, #17]
.L_skip_8:
    ldr	r0, =ScreenWork
    ldrh	r0, [r0, #22]
    movs	r1, #24
    bl	DrawPasswordBox
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrh	r1, [r4, #22]
    lsr	r6, r1, #2
    cmp	r6, #159
    bls	.L_skip_11
    add	r2, r0, #1
    add	r1, r2, #0
    and	r1, r5
    lsl	r1, r1, #4
    add	r0, r5, #0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #19]
    lsr	r2, r2, #4
    and	r2, r5
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #20]
    and	r0, r1
    orr	r0, r2
    strb	r0, [r4, #20]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #0
    b	.L_skip_12
    .ltorg
.L_skip_11:
    ldr	r2, =REG_WIN0V
    lsl	r0, r6, #24
    lsr	r0, r0, #16
    movs	r1, #160
    orr	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r4, #22]
    add	r0, #1
.L_skip_12:
    strh	r0, [r4, #22]
    add	r0, r6, #0
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #144
    bhi	.L_skip_5
    sub	r0, r6, #1
    bl	DrawWideFrameEdge
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    bl	AskToBuyPasswordCard
    add	r0, r5, #0
    ldrb	r2, [r4, #19]
    and	r0, r2
    strb	r0, [r4, #19]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #20]
    and	r0, r1
    strb	r0, [r4, #20]
    ldr	r0, =0xFFFFF00F
    ldrh	r2, [r4, #18]
    and	r0, r2
    movs	r1, #64
    orr	r0, r1
    strh	r0, [r4, #18]
.L_skip_5:
    movs	r0, #0
    movs	r1, #0
    bl	DrawPasswordBox
.L_skip_10:
    ldr	r3, =0x00000804
    add	sp, r3
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
