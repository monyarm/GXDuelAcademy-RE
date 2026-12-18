.file "_F_080DB18C.S"
.thumb
F_080DB18C:
    push	{r4, r5, lr}
    ldr	r0, =UnkRam_02019E60
    ldrb	r1, [r0, #3]
    add	r5, r0, #0
    cmp	r1, #7
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r1, #2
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
.L_case:
    ldrb	r0, [r5, #4]
    add	r0, #1
    strb	r0, [r5, #4]
    ldr	r3, =REG_BLDALPHA
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    lsr	r0, r0, #25
    movs	r1, #16
    sub	r1, r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r0, r1
    strh	r0, [r3, #0]
    cmp	r2, #31
    bhi	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldr	r1, =REG_WIN1V
    ldr	r2, =0x0000203C
    add	r0, r2, #0
    strh	r0, [r1, #0]
    sub	r1, #2
    ldr	r2, =0x00003C58
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r1, #128
    lsl	r1, r1, #5
    add	r0, r1, #0
    strh	r0, [r3, #0]
    b	.L_case_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldrb	r0, [r5, #4]
    add	r0, #1
    strb	r0, [r5, #4]
    ldr	r3, =REG_BLDALPHA
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    lsr	r0, r0, #25
    movs	r1, #16
    sub	r1, r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r0, r1
    strh	r0, [r3, #0]
    cmp	r2, #31
    bhi	.L_skip_5
    b	.L_skip_4
.L_skip_5:
    ldr	r1, =REG_WIN1V
    ldr	r2, =0x00002058
    add	r0, r2, #0
    strh	r0, [r1, #0]
    sub	r1, #2
    ldr	r2, =0x00005878
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r1, #128
    lsl	r1, r1, #5
    add	r0, r1, #0
    strh	r0, [r3, #0]
    b	.L_case_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldrb	r0, [r5, #4]
    add	r0, #1
    strb	r0, [r5, #4]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #63
    bls	.L_skip_4
    ldr	r1, =REG_BLDCNT
    movs	r0, #191
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #16
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x00009FFF
    and	r0, r1
    strh	r0, [r2, #0]
    b	.L_case_4
    .ltorg
.L_case_5:
    ldr	r3, =REG_BLDY
    ldrb	r2, [r5, #4]
    lsl	r1, r2, #24
    lsr	r4, r1, #24
    lsr	r1, r1, #26
    movs	r0, #16
    sub	r0, r0, r1
    strh	r0, [r3, #0]
    add	r2, #1
    strb	r2, [r5, #4]
    cmp	r4, #63
    bls	.L_skip_4
    b	.L_case_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldrb	r0, [r5, #4]
    add	r0, #1
    strb	r0, [r5, #4]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #95
    bls	.L_skip_4
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003A44
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #16
    strh	r0, [r1, #0]
    b	.L_case_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    ldrb	r1, [r5, #4]
    add	r1, #1
    strb	r1, [r5, #4]
    ldr	r3, =REG_BLDALPHA
    lsl	r1, r1, #24
    lsr	r2, r1, #24
    lsr	r1, r1, #25
    movs	r0, #16
    sub	r0, r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r1, r1, #8
    orr	r0, r1
    strh	r0, [r3, #0]
    cmp	r2, #31
    bls	.L_skip_4
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FBFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BLDCNT
    movs	r2, #0
    movs	r0, #0
    strh	r0, [r1, #0]
    strb	r2, [r5, #4]
    b	.L_skip_6
    .ltorg
.L_case_8:
    ldrb	r0, [r5, #4]
    add	r0, #1
    strb	r0, [r5, #4]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #63
    bls	.L_skip_4
.L_case_4:
    movs	r0, #0
    strb	r0, [r5, #4]
.L_skip_6:
    ldrb	r0, [r5, #3]
    add	r0, #1
    strb	r0, [r5, #3]
.L_skip_4:
    movs	r0, #0
    b	.L_return
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
