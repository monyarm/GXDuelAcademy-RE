.file "_F_080CD9F0.S"
.thumb
F_080CD9F0:
.L_loop:
    push	{r4, lr}
    add	r4, r1, #0
    movs	r2, #0
    sub	r0, #1
    cmp	r0, #34
    bls	.L_skip
    b	.L_case_22
.L_skip:
    lsl	r0, r0, #2
.L_loop_2:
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
    .word .L_case_15
    .word .L_case_16
    .word .L_case_17
    .word .L_case_18
    .word .L_case_19
    .word .L_case_20
    .word .L_case_21
    .word .L_case_22
    .word .L_case_23
    .word .L_case_24
    .word .L_case_25
    .word .L_case_26
    .word .L_case_27
    .word .L_case_22
    .word .L_case_22
    .word .L_case_22
    .word .L_case_28
    .word .L_case_29
    .word .L_case_30
    .word .L_case_22
    .word .L_case_31
.L_case:
    bl	F_080CD860
    b	.L_skip_11
.L_case_2:
    bl	F_080CD88C
    b	.L_skip_11
.L_case_3:
    bl	F_080CD8B8
    b	.L_skip_11
.L_case_4:
    bl	F_080CD8E4
    b	.L_skip_11
.L_case_5:
    bl	F_080CD910
.L_skip_3:
    b	.L_skip_11
.L_case_6:
    bl	F_080CD93C
    b	.L_skip_11
.L_case_7:
    bl	F_080CD968
    b	.L_skip_11
.L_case_8:
    bl	F_080CD994
    b	.L_skip_11
.L_case_9:
    bl	F_080CD998
    b	.L_skip_11
.L_case_10:
    bl	F_080CD99C
    b	.L_skip_11
.L_case_11:
    bl	F_080CD9A0
    b	.L_skip_11
.L_case_12:
    bl	F_080CD9A4
    b	.L_skip_11
.L_case_13:
    bl	F_080CD9A8
    b	.L_skip_11
.L_case_14:
    bl	F_080CD9AC
    b	.L_skip_11
.L_case_15:
    bl	F_080CD9B0
.L_skip_7:
    b	.L_skip_11
.L_case_16:
    bl	F_080CD9B4
    b	.L_skip_11
.L_case_17:
    bl	F_080CD9B8
.L_skip_2:
    b	.L_skip_11
.L_case_18:
    bl	F_080CD9BC
    b	.L_skip_11
.L_case_19:
    bl	F_080CD9C0
    b	.L_skip_11
.L_case_20:
    bl	F_080CD9C4
    b	.L_skip_11
.L_case_21:
    bl	F_080CD9C8
.L_skip_5:
    b	.L_skip_11
.L_case_23:
    bl	F_080CD9CC
    b	.L_skip_11
.L_case_24:
    bl	F_080CD9D0
    b	.L_skip_11
.L_case_25:
    bl	F_080CD9D4
    b	.L_skip_11
.L_case_26:
    bl	F_080CD9D8
.L_skip_9:
    b	.L_skip_11
.L_case_27:
    bl	F_080CD9DC
    b	.L_skip_11
.L_case_28:
    bl	F_080CD9E0
    b	.L_skip_11
.L_case_29:
    bl	F_080CD9E4
    b	.L_skip_11
.L_case_30:
    bl	F_080CD9E8
    b	.L_skip_11
.L_case_31:
    bl	F_080CD9EC
.L_skip_11:
    add	r2, r0, #0
.L_case_22:
    ldr	r1, =BaseMemoryAddr
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r1, =0x00004E9E
    add	r0, r0, r1
    strh	r2, [r0, #0]
    add	r0, r2, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
