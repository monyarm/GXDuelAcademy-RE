.file "_F_080A2654.S"
.thumb
    push	{r4, r5, lr}
    sub	sp, #24
    ldr	r2, =0x03001820
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r5, =0x03001800
    cmp	r0, #0
    bne	.L_skip
    strh	r0, [r5, #0]
    strh	r0, [r5, #2]
    movs	r3, #0
    movs	r4, #0
    add	r0, r5, #4
.L_loop:
    strh	r4, [r0, #0]
    add	r0, #2
    add	r3, #1
    cmp	r3, #7
    bls	.L_loop
    movs	r3, #170
    lsl	r3, r3, #1
    add	r1, r2, r3
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    ldrh	r0, [r5, #0]
    cmp	r0, #11
    bls	.L_skip_2
    .hword 0xE1D7   @ b.n	0x80a2a4a
.L_skip_2:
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
    movs	r7, #132
    lsr	r2, r1, #32
    movs	r7, #200
    lsr	r2, r1, #32
    cmp	r0, #88
    lsr	r2, r1, #32
    cmp	r0, #136
    lsr	r2, r1, #32
    cmp	r0, #168
    lsr	r2, r1, #32
    cmp	r1, #28
    lsr	r2, r1, #32
    cmp	r1, #44
    lsr	r2, r1, #32
    cmp	r1, #62
    lsr	r2, r1, #32
    cmp	r1, #88
    lsr	r2, r1, #32
.L_case:
    ldrh	r0, [r5, #0]
    add	r0, #1
    strh	r0, [r5, #0]
    .hword 0xE1B0   @ b.n	0x80a2a4a
.L_case_2:
    add	r1, sp, #8
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r0, #55
    bl	F_080A1EF0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_3
    .hword 0xE1A5   @ b.n	0x80a2a4a
.L_skip_3:
    .hword 0xE124   @ b.n	0x80a294a
.L_case_3:
    movs	r0, #177
    bl	F_080E6A78
    movs	r0, #14
    bl	F_080E6A4C
    ldr	r4, =BaseMemoryAddr
    ldr	r3, =0x00004EB8
    add	r2, r4, r3
    movs	r0, #1
    ldrb	r1, [r2, #0]
    orr	r1, r0
    strb	r1, [r2, #0]
    ldr	r1, =0x00004E60
    add	r2, r4, r1
    ldrb	r3, [r2, #0]
    orr	r0, r3
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #2
    bl	F_080E6A4C
    bl	F_080E67A4
    ldr	r0, =0x0000384C
    add	r1, r4, r0
    ldr	r0, =0xFFFFF000
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    movs	r0, #2
    bl	F_080E6A78
    movs	r0, #79
    bl	F_080E6A78
    movs	r3, #0
    movs	r1, #3
    neg	r1, r1
    ldr	r0, =0x00004E9C
    add	r4, r4, r0
.L_loop_2:
    add	r0, r1, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    add	r4, #4
    add	r3, #1
    cmp	r3, #25
    bls	.L_loop_2
    bl	F_080E6EF8
    .hword 0xE0EF   @ b.n	0x80a294a
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
