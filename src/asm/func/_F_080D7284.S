.file "_F_080D7284.S"
.thumb
F_080D7284:
    push	{r4, lr}
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #3
    movs	r1, #3
    bl	__umodsi3
    add	r2, r0, #0
    lsl	r2, r2, #16
    lsl	r4, r4, #20
    movs	r0, #238
    lsl	r0, r0, #15
    add	r4, r4, r0
    movs	r0, #12
    orr	r4, r0
    lsr	r2, r2, #15
    add	r2, #70
    movs	r1, #192
    lsl	r1, r1, #6
    add	r0, r1, #0
    orr	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    movs	r1, #64
    bl	AddOamEntry
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
