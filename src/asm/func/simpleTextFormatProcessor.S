.file "simpleTextFormatProcessor.S"
.thumb
SimpleTextFormatProcessor:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    add	r4, r0, #0
    add	r5, r1, #0
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    lsl	r3, r3, #16
    lsr	r6, r3, #16
    b	.L_skip
.L_loop:
    ldrb	r0, [r5, #0]
    cmp	r0, #36
    beq	.L_skip_2
    cmp	r0, #36
    bgt	.L_skip_3
    cmp	r0, #35
    beq	.L_skip_4
    b	.L_case_3
.L_skip_3:
    cmp	r0, #64
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_case_3
.L_skip_4:
    ldrb	r0, [r5, #1]
    cmp	r0, #110
    beq	.L_skip_7
    cmp	r0, #110
    bgt	.L_skip_8
    cmp	r0, #62
    beq	.L_skip_9
    cmp	r0, #107
    beq	.L_skip_7
    b	.L_case_3
.L_skip_8:
    cmp	r0, #114
    beq	.L_skip_7
    b	.L_case_3
.L_skip_7:
    movs	r0, #10
    b	.L_skip_10
.L_skip_9:
    add	r5, #7
    b	.L_skip
.L_skip_2:
    ldrb	r0, [r5, #1]
    sub	r0, #108
    cmp	r0, #13
    bls	.L_skip_11
    b	.L_case_3
.L_skip_11:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_3
    .word .L_case_4
    .word .L_case_3
    .word .L_case_3
    .word .L_case_5
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_3
    .word .L_case_6
.L_case_4:
    add	r5, #2
    movs	r1, #2
    mov	r0, sp
    strh	r1, [r0, #0]
    add	r0, r5, #0
    mov	r1, sp
    bl	ParseDecimalDigitsSimple
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    mov	r0, sp
    ldrh	r0, [r0, #0]
    add	r5, r0, r5
    cmp	r6, #0
    beq	.L_skip_12
    movs	r0, #64
    strb	r0, [r4, #0]
    add	r4, #1
    movs	r0, #49
    strb	r0, [r4, #0]
    add	r4, #1
.L_skip_12:
    add	r0, r1, #0
    bl	LoadDuelistShortName
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_080E1E08
    add	r4, r0, #0
    cmp	r6, #0
    bne	.L_skip_13
    b	.L_skip
.L_skip_13:
    movs	r0, #64
    strb	r0, [r4, #0]
    add	r4, #1
    movs	r0, #55
    strb	r0, [r4, #0]
    b	.L_skip_14
.L_case:
    add	r5, #2
    mov	r1, sp
    movs	r0, #2
    strh	r0, [r1, #0]
    add	r0, r5, #0
    bl	ParseDecimalDigitsSimple
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    mov	r0, sp
    ldrh	r0, [r0, #0]
    add	r5, r0, r5
    cmp	r6, #0
    beq	.L_skip_15
    movs	r0, #64
    strb	r0, [r4, #0]
    add	r4, #1
    movs	r0, #51
    strb	r0, [r4, #0]
    add	r4, #1
.L_skip_15:
    add	r0, r1, #0
    bl	GetRankTitle
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_080E1E08
    add	r4, r0, #0
    cmp	r6, #0
    beq	.L_skip
    movs	r0, #64
    strb	r0, [r4, #0]
    add	r4, #1
    movs	r0, #55
    strb	r0, [r4, #0]
    b	.L_skip_14
.L_case_6:
    add	r5, #2
    mov	r1, sp
    movs	r0, #1
    strh	r0, [r1, #0]
    add	r0, r5, #0
    bl	ParseDecimalDigitsSimple
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    mov	r0, sp
    ldrh	r0, [r0, #0]
    add	r5, r0, r5
    cmp	r6, #0
    beq	.L_skip_16
    movs	r0, #64
    strb	r0, [r4, #0]
    add	r4, #1
    movs	r0, #51
    strb	r0, [r4, #0]
    add	r4, #1
.L_skip_16:
    add	r0, r1, #0
    bl	GetDormText
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_080E1E08
    add	r4, r0, #0
    cmp	r6, #0
    beq	.L_skip
    movs	r0, #64
    strb	r0, [r4, #0]
    add	r4, #1
    movs	r0, #55
    strb	r0, [r4, #0]
    b	.L_skip_14
.L_case_2:
    cmp	r6, #0
    beq	.L_skip_17
    movs	r0, #64
    strb	r0, [r4, #0]
    add	r4, #1
    movs	r0, #50
    strb	r0, [r4, #0]
    add	r4, #1
.L_skip_17:
    add	r0, r7, #0
    bl	LoadPlaceName
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_080E1E08
    add	r4, r0, #0
    cmp	r6, #0
    beq	.L_skip_18
    movs	r0, #64
    strb	r0, [r4, #0]
    add	r4, #1
    movs	r0, #55
.L_skip_10:
    strb	r0, [r4, #0]
    add	r4, #1
    b	.L_skip_18
.L_case_5:
    add	r5, #2
    mov	r1, sp
    movs	r0, #2
    strh	r0, [r1, #0]
    add	r0, r5, #0
    bl	ParseDecimalDigitsSimple
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    mov	r0, sp
    ldrh	r0, [r0, #0]
    add	r5, r0, r5
    cmp	r6, #0
    beq	.L_skip_19
    movs	r0, #64
    strb	r0, [r4, #0]
    add	r4, #1
    movs	r0, #51
    strb	r0, [r4, #0]
    add	r4, #1
.L_skip_19:
    add	r0, r1, #0
    bl	LoadPlaceName
    add	r1, r0, #0
    add	r0, r4, #0
    bl	F_080E1E08
    add	r4, r0, #0
    cmp	r6, #0
    beq	.L_skip
    movs	r0, #64
    strb	r0, [r4, #0]
    add	r4, #1
    movs	r0, #55
    strb	r0, [r4, #0]
    b	.L_skip_14
.L_skip_6:
    cmp	r6, #0
    bne	.L_case_3
.L_skip_18:
    add	r5, #2
    b	.L_skip
.L_case_3:
    ldrb	r0, [r5, #0]
    strb	r0, [r4, #0]
    add	r5, #1
.L_skip_14:
    add	r4, #1
.L_skip:
    ldrb	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip_20
    b	.L_loop
.L_skip_20:
    movs	r0, #0
    strb	r0, [r4, #0]
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    str	r0, [sp, #0]
    add	r4, r3, #0
    ldr	r0, [sp, #44]
    ldr	r5, [sp, #48]
    lsl	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #4]
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    lsr	r1, r1, #15
    ldr	r0, =0x04000008
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    movs	r0, #12
    and	r0, r1
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #1
    add	r2, r1, #0
    add	r2, #8
    add	r2, r2, r5
    mov	sl, r2
    add	r1, #16
    add	r1, r5, r1
    lsl	r0, r0, #12
    mov	r3, r9
    lsl	r2, r3, #5
    movs	r3, #192
    lsl	r3, r3, #19
    add	r2, r2, r3
    add	r0, r0, r2
    mov	r6, sl
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #6
    add	r7, r1, r2
    mov	r8, r7
    mov	r6, r8
    add	r6, #8
    bl	LoadDataInWordChuncks
    lsl	r4, r4, #5
    movs	r0, #160
    lsl	r0, r0, #19
    add	r4, r4, r0
    add	r1, r5, #0
    add	r1, #8
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #1
    add	r0, r4, #0
    bl	LoadDataInWordChuncks
    movs	r0, #0
    str	r0, [sp, #8]
    ldrh	r1, [r7, #0]
    cmp	r0, r1
    bcs	.L_skip_21
    ldr	r2, =0x000003FF
    mov	ip, r2
.L_loop_2:
    ldrh	r0, [r6, #0]
    add	r6, #2
    ldrh	r5, [r6, #0]
    add	r6, #2
    movs	r4, #63
    and	r4, r0
    movs	r3, #255
    lsl	r3, r3, #8
    and	r0, r3
    ldr	r3, [sp, #0]
    lsr	r1, r0, #3
    add	r0, r4, #0
    orr	r0, r1
    add	r2, r5, #0
    movs	r7, #192
    lsl	r7, r7, #4
    and	r2, r7
    cmp	r4, #31
    bls	.L_skip_22
    movs	r0, #128
    lsl	r0, r0, #4
    add	r3, r3, r0
    add	r0, r4, #0
    sub	r0, #32
    orr	r1, r0
    lsl	r0, r1, #16
    lsr	r0, r0, #16
.L_skip_22:
    ldr	r1, [sp, #4]
    add	r0, r0, r1
    lsl	r0, r0, #16
    mov	r7, ip
    and	r5, r7
    lsr	r0, r0, #15
    add	r0, r0, r3
    mov	r3, r9
    lsr	r1, r3, #1
    add	r1, r5, r1
    orr	r2, r1
    strh	r2, [r0, #0]
    ldr	r0, [sp, #8]
    add	r0, #1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #8]
    mov	r7, r8
    ldrh	r7, [r7, #0]
    cmp	r0, r7
    bcc	.L_loop_2
.L_skip_21:
    mov	r1, sl
    ldrh	r0, [r1, #0]
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
