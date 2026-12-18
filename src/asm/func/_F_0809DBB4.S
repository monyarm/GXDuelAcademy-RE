.file "_F_0809DBB4.S"
.thumb
F_0809DBB4:
    push	{r4, r5, lr}
    ldr	r0, =UnkRam_03003280
    ldrh	r5, [r0, #0]
    add	r4, r0, #0
    cmp	r5, #4
    bhi	.L_skip
    lsl	r0, r5, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
.L_loop:
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    ldr	r0, [r4, #4]
    ldrh	r1, [r4, #8]
    bl	F_0809DB58
    movs	r0, #30
    strh	r0, [r4, #2]
    b	.L_case_5
.L_case_2:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrh	r1, [r4, #2]
    sub	r0, r1, r0
    strh	r0, [r4, #2]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_4
    movs	r1, #0
.L_skip_4:
    strh	r1, [r4, #2]
    lsl	r0, r1, #16
    cmp	r0, #0
    bne	.L_skip_5
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_case_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r0, #0
    bl	F_08004768
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    movs	r2, #128
    lsl	r2, r2, #19
.L_skip_2:
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FDFF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =UnkRam_03003280
    movs	r1, #30
    strh	r1, [r0, #2]
    ldrh	r1, [r0, #0]
    add	r1, #1
    strh	r1, [r0, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrh	r1, [r4, #2]
    sub	r0, r1, r0
    strh	r0, [r4, #2]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_6
    movs	r1, #0
.L_skip_6:
    strh	r1, [r4, #2]
    lsl	r0, r1, #16
    cmp	r0, #0
    bne	.L_skip_5
.L_case_5:
    ldrh	r0, [r4, #0]
    add	r0, #1
    strh	r0, [r4, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r5, #5
.L_skip_5:
    add	r0, r5, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
