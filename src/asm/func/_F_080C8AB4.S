.file "_F_080C8AB4.S"
.thumb
    push	{r4, lr}
    ldr	r4, =TimedDuelScreen
    add	r0, r4, #0
    movs	r1, #56
    bl	FastClearMemory
    bl	F_080C8A2C
    bl	F_080C8A68
    bl	F_080C9B68
    bl	F_080C9590
    movs	r0, #136
    lsl	r0, r0, #1
    bl	F_080C89AC
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #10]
    and	r0, r1
    movs	r1, #5
    orr	r0, r1
    strb	r0, [r4, #10]
    ldr	r1, =SysState
    ldr	r2, =0x00000226
    add	r1, r1, r2
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
