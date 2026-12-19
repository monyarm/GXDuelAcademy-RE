.file "_F_080BAF54.S"
.thumb
F_080BAF54:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    add	r6, r5, #0
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #2
    movs	r1, #3
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r5, #2
    beq	.L_skip
    cmp	r5, #2
    bgt	.L_skip_2
    cmp	r5, #1
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r6, #3
    beq	.L_skip_5
    b	.L_skip_4
.L_skip:
    ldr	r1, =0x00008080
    ldr	r2, =0xFFDFFFF8
    add	r4, r4, r2
    lsl	r0, r0, #16
    sub	r4, r4, r0
    movs	r2, #237
    lsl	r2, r2, #1
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r1, =0x00008080
    sub	r4, #8
    lsl	r0, r0, #16
    add	r4, r4, r0
    movs	r2, #238
    lsl	r2, r2, #1
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r1, #129
    lsl	r1, r1, #7
    ldr	r3, =0xFFF7FFE0
    add	r4, r4, r3
    sub	r4, r4, r0
    movs	r2, #205
    lsl	r2, r2, #1
    b	.L_skip_6
    .ltorg
.L_skip_4:
    movs	r1, #129
    lsl	r1, r1, #7
    ldr	r2, =0xFFF80000
    add	r4, r4, r2
    add	r4, r4, r0
    movs	r2, #173
    lsl	r2, r2, #1
.L_skip_6:
    movs	r3, #192
    lsl	r3, r3, #6
    add	r0, r3, #0
    orr	r2, r0
    add	r0, r4, #0
    bl	AddOamEntry
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
