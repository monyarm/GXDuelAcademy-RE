.file "_F_080852A4.S"
.thumb
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r1, =0x0200A270
    ldr	r0, =0x00000FFF
    ldrh	r3, [r1, #8]
    and	r0, r3
    add	r3, r1, #0
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, [r3, #8]
    lsl	r1, r1, #15
    lsr	r1, r1, #27
    movs	r0, #15
    and	r0, r1
    sub	r0, #1
    cmp	r0, #4
    bhi	.L_skip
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
.L_case_3:
    movs	r0, #1
    ldrh	r3, [r3, #10]
    and	r0, r3
    cmp	r0, #0
    beq	.L_case_10
.L_case_8:
    ldr	r0, =0x0946C616
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    movs	r0, #1
    ldrh	r3, [r3, #10]
    and	r0, r3
    cmp	r0, #0
    beq	.L_case_11
.L_case_9:
    ldr	r0, =0x0946C64A
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #128
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #127
    and	r0, r2
    cmp	r0, #15
    bhi	.L_case_7
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_2:
    .word .L_case_6
    .word .L_case_7
    .word .L_case_7
    .word .L_case_7
    .word .L_case_7
    .word .L_case_6
    .word .L_case_7
    .word .L_case_7
    .word .L_case_7
    .word .L_case_7
    .word .L_case_6
    .word .L_case
    .word .L_case_2
    .word .L_case_8
    .word .L_case_9
    .word .L_case_5
.L_skip_2:
    movs	r0, #127
    and	r0, r2
    cmp	r0, #15
    bhi	.L_case_7
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_3
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable_3:
    .word .L_case_6
    .word .L_case_7
    .word .L_case_7
    .word .L_case_7
    .word .L_case_7
    .word .L_case_6
    .word .L_case_7
    .word .L_case_7
    .word .L_case_7
    .word .L_case_7
    .word .L_case_6
    .word .L_case
    .word .L_case_2
    .word .L_case_10
    .word .L_case_11
    .word .L_case_5
.L_case_10:
    ldr	r0, =0x0946C606
    b	.L_return
    .ltorg
.L_case_11:
    ldr	r0, =0x0946C62C
    b	.L_return
    .ltorg
.L_case:
    ldr	r0, =0x0946C66E
    b	.L_return
    .ltorg
.L_case_2:
    ldr	r0, =0x0946B088
    b	.L_return
    .ltorg
.L_case_5:
    ldr	r0, =0x0946B082
    b	.L_return
    .ltorg
.L_case_6:
    ldr	r0, =subtype_name_field
    b	.L_return
    .ltorg
.L_case_7:
    movs	r0, #0
.L_return:
    bx	lr
