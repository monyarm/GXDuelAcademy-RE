.file "getFormatCodeArgLength.S"
.thumb
GetFormatCodeArgLength:
    ldrb	r1, [r0, #1]
.ifndef REGION_JP
    ldrb	r2, [r0, #0]
    cmp	r2, #64
    bne	.L_skip
    cmp	r1, #55
    bgt	.L_skip
    cmp	r1, #49
    blt	.L_skip
.L_case:
    movs	r0, #2
    b	.L_return
.endif
.L_skip:
    ldrb	r0, [r0, #0]
    cmp	r0, #36
    beq	.L_skip_2
    movs	r0, #0
    b	.L_return
.L_skip_2:
    add	r0, r1, #0
    sub	r0, #36
    cmp	r0, #85
    bls	.L_skip_3
    b	.L_case_2
.L_skip_3:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
.ifdef REGION_JP
    .word .L_jp
.else
    .word .L_case
.endif
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
.ifdef REGION_JP
    .word .L_jp
.else
    .word .L_case
.endif
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
.ifdef REGION_JP
    .word .L_jp
.else
    .word .L_case
.endif
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_5
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
    .word .L_case_6
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
.ifdef REGION_JP
    .word .L_jp
.else
    .word .L_case
.endif
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
.L_case_5:
    movs	r0, #6
    b	.L_return
.L_case_6:
    movs	r0, #7
    b	.L_return
.L_case_4:
    movs	r0, #4
    b	.L_return
.L_case_3:
    movs	r0, #3
    b	.L_return
.L_jp:
.ifdef REGION_JP
    movs	r0, #2
    b	.L_return
.endif
.L_case_2:
    movs	r0, #1
.L_return:
    bx	lr
