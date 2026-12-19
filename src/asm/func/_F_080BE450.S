.file "_F_080BE450.S"
.thumb
F_080BE450:
    push	{r4, lr}
    ldr	r0, =ScreenWork
    ldr	r0, [r0, #24]
    movs	r1, #5
    bl	F_080BE3A8
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =SysState
    movs	r2, #163
    lsl	r2, r2, #1
    add	r1, r0, r2
    movs	r0, #128
    lsl	r0, r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =0x0000A6E0
    cmp	r0, #0
    beq	.L_skip_2
    add	r2, #4
.L_skip_2:
    ldr	r0, =0x00150010
    movs	r1, #64
    bl	AddOamEntry
.L_skip:
    ldr	r0, =ScreenWork
    ldr	r0, [r0, #24]
    movs	r1, #4
    bl	F_080BE3A8
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =SysState
    movs	r3, #163
    lsl	r3, r3, #1
    add	r1, r0, r3
    movs	r0, #128
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    ldr	r2, =0x0000A6E2
    cmp	r0, #0
    beq	.L_skip_4
    add	r2, #4
.L_skip_4:
    ldr	r0, =0x00150058
    movs	r1, #64
    bl	AddOamEntry
.L_skip_3:
    ldr	r1, =ScreenWork
    ldrh	r0, [r1, #44]
    cmp	r0, #0
    beq	.L_skip_5
    movs	r3, #5
    add	r1, #40
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =SysState
    movs	r4, #163
    lsl	r4, r4, #1
    add	r1, r0, r4
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    movs	r3, #6
.L_skip_6:
    ldr	r0, =0x001800E8
    movs	r1, #128
    lsl	r1, r1, #8
    ldr	r4, =0x0000A680
    add	r2, r4, #0
    orr	r3, r2
    add	r2, r3, #0
    bl	AddOamEntry
.L_skip_5:
    ldr	r1, =ScreenWork
    ldrh	r0, [r1, #44]
    add	r0, #16
    ldrh	r2, [r1, #42]
    cmp	r0, r2
    bge	.L_return
    movs	r4, #5
    add	r1, #40
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, =SysState
    movs	r3, #163
    lsl	r3, r3, #1
    add	r1, r0, r3
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    movs	r4, #6
.L_skip_7:
    ldr	r0, =0x008800E8
    movs	r1, #128
    lsl	r1, r1, #8
    ldr	r3, =0x0000A680
    add	r2, r3, #0
    orr	r4, r2
    movs	r3, #128
    lsl	r3, r3, #6
    add	r2, r4, #0
    bl	F_080E347C
.L_return:
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
