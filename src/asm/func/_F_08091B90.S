.file "_F_08091B90.S"
.thumb
F_08091B90:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #16
    lsr	r5, r2, #16
    ldr	r1, =DuelFieldState
    ldrh	r2, [r1, #2]
    lsl	r0, r2, #23
    lsr	r0, r0, #24
    add	r4, r1, #0
    cmp	r0, #5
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
    .word .L_case_2
    .word .L_case_5
.L_case:
    ldrh	r1, [r4, #2]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    add	r1, r5, #0
    bl	F_08091924
    ldrh	r1, [r4, #10]
    add	r1, #1
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, r0, r1
    strh	r0, [r4, #10]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #24
    bls	.L_skip_3
    ldr	r0, =UnkRam_02020C20
    str	r7, [r0, #68]
    str	r6, [r0, #72]
    add	r0, #76
    strh	r5, [r0, #0]
    movs	r0, #0
    strh	r0, [r4, #10]
    b	.L_skip_4
    .ltorg
.L_case_3:
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #10]
    cmp	r0, #0
    bne	.L_skip_5
    ldr	r0, =0x00000101
    add	r1, r0, #0
    add	r0, r5, #0
    and	r0, r1
    cmp	r0, r1
    beq	.L_skip_6
    movs	r0, #9
    bl	F_080E6D88
    b	.L_skip_5
    .ltorg
.L_skip_6:
    movs	r0, #8
    bl	F_080E6D88
.L_skip_5:
    ldr	r4, =DuelFieldState
    ldrh	r1, [r4, #2]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    add	r1, r5, #0
    bl	F_08091924
    ldrh	r1, [r4, #10]
    add	r1, #1
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, r0, r1
    strh	r0, [r4, #10]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #24
    bls	.L_skip_3
    movs	r0, #0
    strh	r0, [r4, #10]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldrh	r1, [r4, #2]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    add	r1, r5, #0
    bl	F_08091924
    ldrh	r1, [r4, #10]
    add	r1, #1
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, r0, r1
    strh	r0, [r4, #10]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #24
    bls	.L_skip_3
    movs	r0, #0
    strh	r0, [r4, #10]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldrh	r1, [r4, #2]
    lsl	r0, r1, #23
    lsr	r0, r0, #24
    add	r1, r5, #0
    bl	F_08091924
.L_skip_4:
    ldrh	r2, [r4, #2]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #2]
.L_skip_3:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    bl	F_080E2350
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, =DuelFieldState
    ldr	r0, =0x0000FFBF
    ldrh	r1, [r2, #4]
    and	r0, r1
    strh	r0, [r2, #4]
    ldrh	r3, [r2, #2]
    lsl	r1, r3, #23
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #2]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =0xFFFFFE01
    and	r0, r2
    strh	r0, [r1, #2]
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
