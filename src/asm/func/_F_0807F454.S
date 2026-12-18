.file "_F_0807F454.S"
.thumb
F_0807F454:
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r2, #0
    cmp	r0, #5
    bhi	.L_skip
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
    .word .L_case_3
    .word .L_case_4
    .word .L_case_4
.L_case:
    ldr	r0, =UnkRam_02028240
    ldrb	r0, [r0, #6]
    cmp	r0, #1
    beq	.L_skip
    movs	r2, #1
    b	.L_skip_2
    .ltorg
.L_case_2:
    ldr	r0, =UnkRam_02028240
    ldrb	r0, [r0, #6]
    cmp	r0, #3
    bne	.L_skip
    movs	r2, #2
    b	.L_skip_2
    .ltorg
.L_case_3:
    ldr	r0, =UnkRam_02028240
    ldrb	r0, [r0, #6]
    cmp	r0, #1
    bne	.L_skip
    movs	r2, #2
    b	.L_skip_2
    .ltorg
.L_case_4:
    ldr	r0, =UnkRam_02028240
    ldrb	r0, [r0, #6]
    cmp	r0, #3
    beq	.L_skip
    movs	r2, #3
.L_skip:
    cmp	r2, #0
    beq	.L_skip_3
.L_skip_2:
    ldr	r1, =UnkRam_02028240
    movs	r0, #1
    ldrb	r3, [r1, #10]
    orr	r0, r3
    strb	r0, [r1, #10]
.L_skip_3:
    add	r0, r2, #0
    bx	lr
    .ltorg
