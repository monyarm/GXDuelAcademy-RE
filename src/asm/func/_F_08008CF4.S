.file "_F_08008CF4.S"
.thumb
F_08008CF4:
    ldr	r1, =DuelFieldState
    add	r0, r1, #0
    add	r0, #41
    ldrb	r0, [r0, #0]
    add	r3, r1, #0
    cmp	r0, #5
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    ldr	r0, =PlayerDuelData
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r1, #9
    bhi	.L_skip_3
    add	r0, r3, #0
    add	r0, #42
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #8
    movs	r0, #15
    orr	r1, r0
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r2, r3, #0
    add	r2, #42
    add	r0, r3, #0
    add	r0, #43
    ldrb	r2, [r2, #0]
    ldrb	r0, [r0, #0]
    add	r1, r2, r0
    lsl	r1, r1, #24
    movs	r0, #240
    lsl	r0, r0, #12
    b	.L_skip_5
.L_case_2:
    add	r0, r3, #0
    add	r0, #40
    ldrb	r0, [r0, #0]
    cmp	r0, #6
    bgt	.L_skip_6
    cmp	r0, #2
    bge	.L_skip_7
    cmp	r0, #1
    beq	.L_skip_8
    b	.L_skip_2
.L_skip_6:
    cmp	r0, #7
    beq	.L_skip_9
    b	.L_skip_2
.L_skip_8:
    movs	r0, #11
    b	.L_return
.L_skip_7:
    sub	r1, r0, #2
    lsl	r1, r1, #24
    movs	r0, #160
    lsl	r0, r0, #11
    b	.L_skip_10
.L_skip_9:
    movs	r0, #12
    b	.L_return
.L_case_3:
    add	r0, r3, #0
    add	r0, #40
    ldrb	r0, [r0, #0]
    sub	r0, #1
    cmp	r0, #7
    bls	.L_skip_11
    b	.L_skip_2
.L_skip_11:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_2:
    .word .L_case_7
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
.L_case_7:
    movs	r0, #10
    b	.L_return
.L_case_8:
    add	r0, r3, #0
    add	r0, #40
    ldrb	r0, [r0, #0]
    sub	r0, #2
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    b	.L_return
.L_case_9:
    movs	r0, #13
    b	.L_return
.L_case_10:
    movs	r0, #14
    b	.L_return
.L_case_4:
    add	r0, r3, #0
    add	r0, #40
    ldrb	r0, [r0, #0]
    cmp	r0, #7
    bhi	.L_skip_2
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_3:
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_13
    .word .L_case_14
.L_case_11:
    movs	r0, #142
    b	.L_return
.L_case_12:
    movs	r0, #141
    b	.L_return
.L_case_13:
    add	r1, r3, #0
    add	r1, #40
    movs	r0, #6
    ldrb	r1, [r1, #0]
    sub	r0, r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    movs	r1, #128
    orr	r0, r1
    b	.L_return
.L_case_14:
    movs	r0, #138
    b	.L_return
.L_case_5:
    add	r0, r3, #0
    add	r0, #40
    ldrb	r0, [r0, #0]
    cmp	r0, #6
    bgt	.L_skip_12
    cmp	r0, #2
    bge	.L_skip_13
    cmp	r0, #1
    beq	.L_skip_14
    b	.L_skip_2
.L_skip_12:
    cmp	r0, #7
    beq	.L_skip_15
    b	.L_skip_2
.L_skip_14:
    movs	r0, #140
    b	.L_return
.L_skip_13:
    movs	r1, #6
    sub	r1, r1, r0
    lsl	r1, r1, #24
    movs	r0, #133
    lsl	r0, r0, #16
.L_skip_10:
    orr	r0, r1
    lsr	r0, r0, #16
    b	.L_return
.L_skip_15:
    movs	r0, #139
    b	.L_return
.L_case_6:
    ldr	r1, =PlayerDuelData
    ldr	r2, =UnkRam_02024D73 - PlayerDuelData
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsr	r2, r0, #7
    ldr	r0, =UnkRam_02024D74 - PlayerDuelData
    add	r1, r1, r0
    movs	r0, #63
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r0, #9
    bhi	.L_skip_16
    add	r0, r3, #0
    add	r0, #42
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #8
    movs	r0, #143
    orr	r1, r0
    b	.L_skip_4
    .ltorg
.L_skip_16:
    add	r2, r3, #0
    add	r2, #42
    add	r0, r3, #0
    add	r0, #44
    ldrb	r2, [r2, #0]
    ldrb	r0, [r0, #0]
    add	r1, r2, r0
    lsl	r1, r1, #24
    movs	r0, #143
    lsl	r0, r0, #16
.L_skip_5:
    orr	r0, r1
    lsr	r1, r0, #16
.L_skip_4:
    add	r0, r1, #0
    b	.L_return
.L_skip_2:
    ldr	r0, =0x0000FFFF
.L_return:
    bx	lr
    .ltorg
