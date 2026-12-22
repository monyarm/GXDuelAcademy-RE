.file "_F_08094C30.S"
.thumb
F_08094C30:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #24
    lsr	r3, r0, #24
    lsl	r1, r1, #24
    lsr	r2, r1, #24
    cmp	r2, #0
    beq	.L_skip
    cmp	r2, #1
    beq	.L_skip_2
    ldr	r0, =DuelFieldState
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #228
    lsl	r0, r0, #1
    asr	r0, r3
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =DuelFieldState
    ldrh	r1, [r0, #14]
    add	r1, #8
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #240
    lsl	r0, r0, #1
    asr	r0, r3
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =DuelFieldState
    ldrh	r1, [r0, #14]
    add	r1, #8
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r0, =DuelFieldState
    ldrh	r1, [r0, #14]
    sub	r1, #8
.L_skip_5:
    strh	r1, [r0, #14]
.L_skip_3:
    mov	r8, r0
    mov	r1, r8
    ldr	r0, [r1, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip_6
    cmp	r0, #1
    bgt	.L_skip_7
    cmp	r0, #0
    beq	.L_skip_8
    b	.L_skip_9
    .ltorg
.L_skip_7:
    cmp	r0, #2
    beq	.L_skip_10
    cmp	r0, #3
    bne	.L_skip_11
    b	.L_skip_12
.L_skip_11:
    b	.L_skip_9
.L_skip_8:
    movs	r0, #128
    lsl	r0, r0, #19
    ldrh	r1, [r0, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r2, r3, #0
    orr	r1, r2
    strh	r1, [r0, #0]
    ldr	r2, =VRAM + 0x100
    movs	r3, #192
    movs	r0, #0
    ldr	r1, =0xFFFFA000
    add	r7, r1, #0
.L_loop_2:
    movs	r1, #0
    add	r4, r2, #0
    add	r4, #64
    add	r5, r3, #0
    add	r5, #8
    add	r6, r0, #1
.L_loop:
    add	r0, r1, #0
    cmp	r1, #0
    bge	.L_skip_13
    add	r0, r1, #7
.L_skip_13:
    asr	r0, r0, #3
    lsl	r0, r0, #3
    sub	r0, r1, r0
    add	r0, r3, r0
    orr	r0, r7
    strh	r0, [r2, #0]
    add	r2, #2
    add	r1, #1
    cmp	r1, #31
    ble	.L_loop
    add	r2, r4, #0
    lsl	r0, r5, #16
    lsr	r3, r0, #16
    add	r0, r6, #0
    cmp	r0, #7
    ble	.L_loop_2
    mov	r3, r8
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
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    cmp	r2, #0
    beq	.L_skip_15
    cmp	r2, #1
    beq	.L_skip_16
    b	.L_skip_17
.L_skip_15:
    add	r0, r3, #0
    bl	F_080948F4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_17
    mov	r0, r8
    ldr	r2, [r0, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r2
    orr	r0, r1
    mov	r1, r8
    str	r0, [r1, #0]
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    .hword 0xF7FF
    .hword 0xFEAC, 0x0400   @ cdp2	4, 10, cr0, cr12, cr0, {0}
    cmp	r0, #0
    beq	.L_skip_17
    mov	r3, r8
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
    b	.L_skip_17
    .ltorg
.L_skip_10:
    ldr	r0, [pc, #80]
    movs	r1, #128
    lsl	r1, r1, #2
    bl	FastClearMemory
    ldr	r4, =REG_IME
    movs	r5, #0
    strh	r5, [r4, #0]
    ldr	r2, =REG_IE
    ldrh	r3, [r2, #0]
    ldr	r1, =0x0000FFFD
    add	r0, r1, #0
    and	r0, r3
    strh	r0, [r2, #0]
    movs	r3, #1
    strh	r3, [r4, #0]
    strh	r5, [r4, #0]
    ldrh	r0, [r2, #0]
    and	r1, r0
    strh	r1, [r2, #0]
    ldr	r1, =IrqHandlerTable
    movs	r0, #0
    str	r0, [r1, #4]
    strh	r3, [r4, #0]
    mov	r1, r8
    strh	r0, [r1, #10]
    strh	r0, [r1, #12]
    ldr	r2, [r1, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r2
    orr	r0, r1
    mov	r2, r8
    str	r0, [r2, #0]
.L_skip_17:
    movs	r0, #0
    b	.L_return
    .hword 0x0000
    lsl	r0, r0, #4
    lsl	r0, r0, #24
    .ltorg
.L_skip_12:
    .hword 0xF04D
    .ifdef REGION_JP
    .hword 0xFC6C, 0x2280
    .else
    .hword 0xFCCA, 0x2280   @ stc2l	2, cr2, [sl], {128}	@ 0x80
    .endif
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =0xFFFFFE01
    mov	r3, r8
    ldrh	r3, [r3, #2]
    and	r0, r3
    mov	r1, r8
    strh	r0, [r1, #2]
    movs	r0, #0
    strh	r0, [r1, #6]
    ldr	r0, =0x0000FBFD
    ldrh	r2, [r1, #4]
    and	r0, r2
    strh	r0, [r1, #4]
    ldr	r2, [r1, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_unk_0_9_MASK
    and	r0, r2
    orr	r0, r1
    mov	r3, r8
.L_skip_14:
    str	r0, [r3, #0]
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    mov	r1, r8
    ldr	r0, [r1, #0]
    ldr	r1, =~DuelFieldState_unk_0_9_MASK
    and	r0, r1
    mov	r2, r8
    str	r0, [r2, #0]
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
