.file "_F_080A6850.S"
.thumb
F_080A6850:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r7, =exam_offset_table
    ldrh	r2, [r1, #30]
    lsl	r0, r2, #2
    add	r0, r0, r7
    ldr	r0, [r0, #0]
    ldr	r5, =exam_data
    add	r4, r0, r5
    ldrh	r0, [r4, #18]
    add	r3, r0, r4
    add	r6, r1, #0
    add	r6, #88
    ldrb	r1, [r3, #0]
    cmp	r1, #94
    bne	.L_skip
    ldrb	r1, [r3, #1]
    sub	r1, #48
    movs	r0, #100
    mul	r1, r0
    ldrb	r2, [r3, #2]
    sub	r2, #48
    lsl	r0, r2, #2
    add	r0, r0, r2
    lsl	r0, r0, #1
    add	r1, r1, r0
    sub	r1, #48
    ldrb	r3, [r3, #3]
    add	r1, r3, r1
    lsl	r1, r1, #2
    add	r1, r1, r7
    ldr	r1, [r1, #0]
    add	r0, r5, #0
    add	r0, #18
    add	r0, r1, r0
    ldrh	r0, [r0, #0]
    add	r0, r0, r5
    add	r3, r1, r0
.L_skip:
    add	r0, r4, #0
    add	r1, r3, #0
    add	r2, r6, #0
    movs	r3, #1
    bl	ReplaceCardnameInTemplate
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
