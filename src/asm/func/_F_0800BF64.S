.file "_F_0800BF64.S"
.thumb
    push	{lr}
    bl	F_0809B9AC
    ldr	r0, =0x02028200
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r0, =0x02019F00
    ldr	r1, =0x00000437
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #4
    sub	r0, #1
    cmp	r0, #11
    bhi	.L_case_4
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
    .word .L_case_4
    .word .L_case_4
    .word .L_case_6
    .word .L_case_2
    .word .L_case_3
    .word .L_case_7
    .word .L_case
.L_case:
    ldr	r0, =0x0946C726
    movs	r1, #0
    movs	r2, #0
    bl	F_0809BBD4
    b	.L_case_4
    .ltorg
.L_case_5:
    ldr	r0, =0x03000270
    ldr	r2, =0x0000042C
    add	r0, r0, r2
    movs	r1, #4
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r0, =0x0946C6CE
    cmp	r1, #0
    bne	.L_skip_3
    ldr	r3, =0x00000C28
    add	r0, r0, r3
.L_skip_3:
    ldr	r1, =0x0946D300
    add	r2, r1, #0
    add	r2, #8
    bl	F_0809BBD4
    b	.L_case_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldr	r0, =0x0946C6CE
    ldr	r2, =0xFFFFE9A8
    add	r1, r0, r2
    ldr	r3, =0xFFFFE9AE
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r0, =0x094687DA
    ldr	r2, =0x0000289C
    add	r1, r0, r2
    ldr	r3, =0x000028A2
.L_skip_4:
    add	r2, r0, r3
    bl	F_0809BBD4
    b	.L_case_4
    .ltorg
.L_case_3:
    ldr	r0, =0x0946C688
    add	r1, r0, #0
    add	r1, #30
    add	r2, r0, #0
    add	r2, #40
    bl	F_0809BBD4
    b	.L_case_4
    .ltorg
.L_case_7:
    ldr	r0, =0x0946C6CE
    add	r1, r0, #0
    sub	r1, #40
    add	r2, r0, #0
    sub	r2, #30
    bl	F_0809BBD4
.L_case_4:
    ldr	r1, =0x02028200
    ldrb	r0, [r1, #0]
    add	r0, #1
    strb	r0, [r1, #0]
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    bl	F_0809BDDC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r1}
    bx	r1
