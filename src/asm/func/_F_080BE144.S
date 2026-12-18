.file "_F_080BE144.S"
.thumb
F_080BE144:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r0, #33
    cmp	r0, #13
    bls	.L_skip
    b	.L_skip_2
.L_skip:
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
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
.L_case:
    movs	r0, #5
    b	.L_skip_3
.L_case_2:
    movs	r0, #2
    b	.L_skip_4
.L_case_3:
    movs	r0, #69
    b	.L_skip_3
.L_case_4:
    movs	r0, #13
    b	.L_skip_3
.L_case_5:
    movs	r0, #23
    b	.L_skip_3
.L_case_6:
    movs	r0, #4
.L_skip_4:
    movs	r1, #1
    bl	GetDuelStatByType
    cmp	r0, #9
    ble	.L_skip_2
    b	.L_skip_5
.L_case_7:
    movs	r0, #67
    b	.L_skip_3
.L_case_8:
    ldr	r2, =BaseMemoryAddr
    ldr	r0, =0x000060D4
    add	r1, r2, r0
    movs	r3, #2
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =0x000060D8
    add	r1, r2, r0
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =0x000060DC
    add	r1, r2, r0
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =0x000060E0
    add	r1, r2, r0
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    b	.L_skip_6
    .ltorg
.L_case_9:
    movs	r0, #11
    movs	r1, #0
    bl	GetDuelStatByType
    add	r4, r0, #0
    movs	r0, #11
    b	.L_skip_7
.L_case_10:
    movs	r0, #25
    movs	r1, #0
    bl	GetDuelStatByType
    add	r4, r0, #0
    movs	r0, #25
    b	.L_skip_7
.L_case_11:
    movs	r0, #70
    b	.L_skip_3
.L_case_12:
    movs	r0, #21
    movs	r1, #0
    bl	GetDuelStatByType
    add	r4, r0, #0
    movs	r0, #21
.L_skip_7:
    movs	r1, #6
    bl	GetDuelStatByType
    cmn	r4, r0
    beq	.L_skip_2
.L_skip_5:
    movs	r0, #1
    b	.L_return
.L_case_13:
    movs	r0, #7
    b	.L_skip_3
.L_case_14:
    movs	r0, #66
.L_skip_3:
    bl	GetFlag
    lsl	r0, r0, #16
.L_skip_6:
    cmp	r0, #0
    bne	.L_skip_5
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
