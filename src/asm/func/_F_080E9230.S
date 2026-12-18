.file "_F_080E9230.S"
.thumb
F_080E9230:
    push	{r4, lr}
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    bl	F_080E84C0
    bl	F_080E6E10
    cmp	r4, #1
    bne	.L_skip
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000F0FF
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =ScreenWork
    ldrh	r0, [r1, #2]
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r0, #1
    beq	.L_skip_3
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrh	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =SysState
    movs	r1, #249
    lsl	r1, r1, #1
    add	r2, r0, r1
    ldr	r0, =0xFFFFC03F
    ldrh	r3, [r2, #0]
    and	r0, r3
    movs	r3, #176
    lsl	r3, r3, #2
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r2, [pc, #40]
    ldr	r0, =0x00000202
    add	r1, r2, r0
    movs	r0, #1
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    movs	r0, #249
    lsl	r0, r0, #1
    add	r2, r2, r0
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #192
    lsl	r3, r3, #2
.L_skip_4:
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip:
    add	r0, r4, #0
    pop	{r4}
    pop	{r1}
    bx	r1
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
