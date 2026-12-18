.file "_F_080CB938.S"
.thumb
F_080CB938:
    push	{r4, lr}
    add	r4, r1, #0
    movs	r2, #0
    sub	r0, #1
    cmp	r0, #34
    bls	.L_skip
    b	.L_case_22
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
    add	r0, r4, #0
    bl	F_080CB1B8
    b	.L_skip_2
.L_case_2:
    add	r0, r4, #0
    bl	F_080CB238
    b	.L_skip_2
.L_case_3:
    add	r0, r4, #0
    bl	F_080CB2E8
    b	.L_skip_2
.L_case_4:
    add	r0, r4, #0
    bl	F_080CB314
    b	.L_skip_2
.L_case_5:
    add	r0, r4, #0
    bl	F_080CB360
    b	.L_skip_2
.L_case_6:
    add	r0, r4, #0
    bl	F_080CB3EC
    b	.L_skip_2
.L_case_7:
    add	r0, r4, #0
    bl	F_080CB430
    b	.L_skip_2
.L_case_8:
    add	r0, r4, #0
    bl	F_080CB470
    b	.L_skip_2
.L_case_9:
    add	r0, r4, #0
    bl	F_080CB494
    b	.L_skip_2
.L_case_10:
    add	r0, r4, #0
    bl	F_080CB50C
    b	.L_skip_2
.L_case_11:
    add	r0, r4, #0
    bl	F_080CB56C
    b	.L_skip_2
.L_case_12:
    add	r0, r4, #0
    bl	F_080CB5D4
    b	.L_skip_2
.L_case_13:
    add	r0, r4, #0
    bl	F_080CB5F4
    b	.L_skip_2
.L_case_14:
    add	r0, r4, #0
    bl	F_080CB614
    b	.L_skip_2
.L_case_15:
    add	r0, r4, #0
    bl	F_080CB6DC
    b	.L_skip_2
.L_case_16:
    add	r0, r4, #0
    bl	F_080CB724
    b	.L_skip_2
.L_case_17:
    add	r0, r4, #0
    bl	F_080CB76C
    b	.L_skip_2
.L_case_18:
    add	r0, r4, #0
    bl	F_080CB7B4
    b	.L_skip_2
.L_case_19:
    add	r0, r4, #0
    bl	F_080CB800
    b	.L_skip_2
.L_case_20:
    add	r0, r4, #0
    bl	F_080CB834
    b	.L_skip_2
.L_case_21:
    add	r0, r4, #0
    bl	F_080CB888
    b	.L_skip_2
.L_case_23:
    add	r0, r4, #0
    bl	F_080CB8D4
    b	.L_skip_2
.L_case_24:
    add	r0, r4, #0
    bl	F_080CB8D8
    b	.L_skip_2
.L_case_25:
    add	r0, r4, #0
    bl	F_080CB8DC
    b	.L_skip_2
.L_case_26:
    add	r0, r4, #0
    bl	F_080CB8E0
    b	.L_skip_2
.L_case_27:
    add	r0, r4, #0
    bl	F_080CB8E4
    b	.L_skip_2
.L_case_28:
    add	r0, r4, #0
    bl	F_080CB8E8
    b	.L_skip_2
.L_case_29:
    add	r0, r4, #0
    bl	F_080CB920
    b	.L_skip_2
.L_case_30:
    add	r0, r4, #0
    bl	F_080CB924
    b	.L_skip_2
.L_case_31:
    add	r0, r4, #0
    bl	F_080CB934
.L_skip_2:
    add	r2, r0, #0
.L_case_22:
    ldr	r1, =BaseMemoryAddr
    lsl	r0, r4, #2
    add	r0, r0, r1
    ldr	r1, =0x00004E9E
    add	r0, r0, r1
    strh	r2, [r0, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
