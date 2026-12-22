.file "_F_080DE75C.S"
.thumb
F_080DE75C:
.ifdef REGION_JP
    add	r2, r0, #0
    movs	r3, #0
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    bne	.L_jp
    b	.L_jp_2
.L_jp:
    movs	r0, #0
    ldrsb	r0, [r2, r0]
    cmp	r0, #0
    bge	.L_jp_3
    b	.L_jp_4
.L_jp_3:
    ldrb	r0, [r2, #0]
    sub	r0, #9
    cmp	r0, #55
    bhi	.L_jp_5
    lsl	r0, r0, #2
    ldr	r1, =.L_jp_6
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jp_6:
    .word .L_jp_2
    .word .L_jp_2
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_2
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_2
    .word .L_jp_7
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_8
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_7
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_7
    .word .L_jp_7
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_5
    .word .L_jp_7
    .word .L_jp_8
.L_jp_8:
    add	r2, #1
    b	.L_jp_9
.L_jp_7:
    add	r3, #1
    b	.L_jp_2
.L_jp_5:
    add	r3, #1
.L_jp_9:
    add	r2, #1
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_jp_10
    b	.L_jp
.L_jp_10:
    b	.L_jp_2
.L_jp_4:
    cmp	r3, #0
    beq	.L_jp_11
    add	r0, r3, #0
    b	.L_jp_12
.L_jp_2:
    cmp	r3, #0
    beq	.L_jp_13
    add	r0, r3, #0
    b	.L_jp_12
.L_jp_11:
    movs	r0, #2
    b	.L_jp_12
.L_jp_13:
    movs	r0, #1
.L_jp_12:
    bx	lr
    .hword 0x0000
.else
    add	r2, r0, #0
    movs	r3, #0
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    bne	.L_skip
    b	.L_case
.L_skip:
    movs	r0, #0
    ldrsb	r0, [r2, r0]
    cmp	r0, #0
    bge	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldrb	r0, [r2, #0]
    sub	r0, #9
    cmp	r0, #55
    bls	.L_skip_4
    b	.L_case_2
.L_skip_4:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case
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
    .word .L_case
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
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
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
.L_case_4:
    add	r2, #1
    b	.L_skip_5
.L_case_3:
    add	r3, #1
    b	.L_case
.L_case_5:
    add	r3, #1
    ldrb	r0, [r2, #1]
    cmp	r0, #46
    beq	.L_skip_5
    add	r0, r3, #0
    b	.L_return
.L_case_2:
    add	r3, #1
.L_skip_5:
    add	r2, #1
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip
.L_skip_6:
    b	.L_case
.L_skip_3:
    cmp	r3, #0
    beq	.L_skip_7
    add	r0, r3, #0
    b	.L_return
.L_case:
    cmp	r3, #0
    beq	.L_skip_8
    add	r0, r3, #0
    b	.L_return
.L_skip_7:
    movs	r0, #2
    b	.L_return
.L_skip_8:
    movs	r0, #1
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
.endif
