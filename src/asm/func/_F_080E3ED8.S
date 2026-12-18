.file "_F_080E3ED8.S"
.thumb
F_080E3ED8:
    push	{r4, r5, lr}
    add	r5, r0, #0
    movs	r0, #128
    lsl	r0, r0, #19
    ldrh	r4, [r0, #0]
    ldr	r0, =OBJ_PLTT
    movs	r1, #128
    lsl	r1, r1, #2
    bl	CallsFastClearMemory
    movs	r0, #7
    and	r0, r4
    cmp	r0, #5
    bhi	.L_skip
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
.L_case:
    ldr	r0, =OBJ_VRAM
    movs	r1, #128
    lsl	r1, r1, #8
    bl	CallsFastClearMemory
    b	.L_skip
    .ltorg
.L_case_2:
    ldr	r0, =OBJ_VRAM + 0x4000
    movs	r1, #128
    lsl	r1, r1, #7
    bl	CallsFastClearMemory
    b	.L_skip
    .ltorg
.L_case_3:
    ldr	r0, =OBJ_VRAM + 0x4000
    movs	r1, #128
    lsl	r1, r1, #7
    bl	CallsFastClearMemory
.L_skip:
    cmp	r5, #0
    beq	.L_skip_2
    ldr	r0, =SysState
    movs	r1, #222
    lsl	r1, r1, #1
    add	r0, r0, r1
    str	r5, [r0, #0]
.L_skip_2:
    bl	F_080E2BF4
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
