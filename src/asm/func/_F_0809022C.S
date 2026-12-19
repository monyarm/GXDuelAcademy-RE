.file "_F_0809022C.S"
.thumb
F_0809022C:
    push	{r4, r5, r6, r7, lr}
    ldr	r1, =DuelFieldState
    ldr	r0, [r1, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    add	r5, r1, #0
    cmp	r0, #4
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
.L_case:
    ldr	r1, =REG_WIN0H
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r2, =0x00005050
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #63
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #57
    strh	r0, [r1, #0]
    sub	r1, #74
    movs	r3, #248
    lsl	r3, r3, #6
    add	r0, r3, #0
    strh	r0, [r1, #0]
    movs	r0, #0
    strh	r0, [r5, #6]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    movs	r7, #1
    add	r2, r7, #0
    lsl	r2, r0
    ldrh	r0, [r5, #6]
    add	r2, r0, r2
    movs	r6, #0
    strh	r2, [r5, #6]
    ldr	r4, =REG_WIN0V
    add	r3, r2, #0
    add	r1, r3, #0
    add	r1, #80
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    movs	r0, #80
    sub	r0, r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r4, #0]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    cmp	r2, #79
    bhi	.L_skip_4
    b	.L_skip_2
.L_skip_4:
    strh	r6, [r5, #6]
    ldr	r3, =REG_IME
    strh	r6, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =IrqHandlerTable
    ldr	r0, =F_0808FA20 + 0x711
    str	r0, [r1, #4]
    strh	r7, [r3, #0]
    strh	r6, [r3, #0]
    ldrh	r0, [r2, #0]
    movs	r1, #2
    orr	r0, r1
    strh	r0, [r2, #0]
    strh	r7, [r3, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #1
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r6, #1
    add	r0, r6, #0
    lsl	r0, r1
    ldrh	r1, [r5, #6]
    add	r0, r1, r0
    movs	r4, #0
    strh	r0, [r5, #6]
    bl	F_08090174
    ldrh	r2, [r5, #6]
    cmp	r2, #39
    bls	.L_skip_2
    ldr	r3, =REG_IME
    strh	r4, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    strh	r6, [r3, #0]
    ldr	r0, =REG_BG0VOFS
    strh	r4, [r0, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    strh	r4, [r5, #6]
.L_skip_3:
    ldr	r2, [r5, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    .hword 0x2004
    bl	F_080E26A4
    cmp	r0, #0
    beq	.L_skip_2
    bl	F_08099A84
    ldr	r3, =DuelFieldState
    ldr	r2, [r3, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_2
    .ltorg
.L_case_5:
    .hword 0x2004
    bl	F_080E271C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
