.file "dialogShowWithDuelistPortrait.S"
.thumb
DialogShowWithDuelistPortrait:
    push	{r4, r5, r6, lr}
    ldrh	r4, [r0, #0]
    ldrh	r5, [r0, #2]
    ldr	r1, =0x03001820
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    cmp	r5, #11
    bne	.L_skip_2
    movs	r0, #84
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #84
    bl	F_080E6A4C
    movs	r0, #5
    movs	r1, #30
    movs	r2, #1
    movs	r3, #1
    bl	F_080E6CF8
.L_skip_2:
    ldr	r1, =0x00000B01
    ldr	r2, =0x0000081D
    add	r0, r4, #0
    bl	DialogFormatSetup
    movs	r4, #0
    ldr	r3, =0x03002EF0
    movs	r2, #2
    neg	r2, r2
    movs	r6, #228
    lsl	r6, r6, #1
    add	r1, r3, r6
.L_loop:
    movs	r0, #172
    mul	r0, r4
    add	r0, r0, r3
    ldrh	r0, [r0, #12]
    cmp	r0, r5
    beq	.L_skip_3
    cmp	r5, #36
    bne	.L_skip_4
.L_skip_3:
    movs	r0, #1
    ldrb	r6, [r1, #0]
    orr	r0, r6
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    add	r0, r2, #0
    ldrb	r6, [r1, #0]
    and	r0, r6
.L_skip_5:
    strb	r0, [r1, #0]
    cmp	r5, #0
    bne	.L_skip_6
    add	r0, r2, #0
    ldrb	r6, [r1, #0]
    and	r0, r6
    strb	r0, [r1, #0]
.L_skip_6:
    add	r1, #20
    add	r4, #1
    cmp	r4, #1
    bls	.L_loop
    ldr	r1, =0x03001820
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    movs	r4, #0
    ldr	r0, =0x03002EF0
    movs	r5, #0
    movs	r1, #228
    lsl	r1, r1, #1
    add	r6, r0, r1
.L_loop_2:
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #31
    cmp	r0, #0
    beq	.L_skip_7
    bl	F_080BD608
    cmp	r0, #0
    beq	.L_skip_8
    lsr	r0, r5, #16
    movs	r1, #6
    movs	r2, #1
    bl	F_08001438
    b	.L_skip_9
    .ltorg
.L_skip_8:
    lsr	r0, r5, #16
    movs	r1, #7
    movs	r2, #0
    bl	F_08001438
    b	.L_skip_9
.L_skip_7:
    lsr	r0, r5, #16
    movs	r1, #4
    movs	r2, #1
    bl	F_08001438
.L_skip_9:
    movs	r0, #128
    lsl	r0, r0, #9
    add	r5, r5, r0
    add	r6, #20
    add	r4, #1
    cmp	r4, #1
    bls	.L_loop_2
    ldr	r0, =0x03000040
    movs	r2, #163
    lsl	r2, r2, #1
    add	r1, r0, r2
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    movs	r0, #32
    bl	DialogSetPortraitId
    b	.L_skip_11
    .ltorg
.L_skip_10:
    movs	r0, #16
    bl	DialogSetPortraitId
.L_skip_11:
    bl	DialogUpdateAndCheckBusy
    cmp	r0, #0
    bne	.L_skip_12
    movs	r0, #0
    b	.L_return
.L_skip_12:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
