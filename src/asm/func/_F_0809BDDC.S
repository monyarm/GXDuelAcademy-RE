.file "_F_0809BDDC.S"
.thumb
    push	{r4, r5, lr}
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #192
    lsl	r3, r3, #5
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r4, =DuelSettings
    movs	r5, #0
    movs	r0, #4
    strb	r0, [r4, #1]
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    strb	r5, [r4, #0]
    strb	r5, [r4, #1]
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    push	{lr}
    ldrh	r0, [r0, #0]
    lsr	r2, r0, #8
    movs	r1, #255
    and	r1, r0
    cmp	r2, #26
    bne	.L_skip_2
    ldr	r0, =BaseMemoryAddr
    ldr	r2, =0x0000384C
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #20
    lsr	r2, r0, #20
.L_skip_2:
    cmp	r1, #3
    bne	.L_skip_3
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x0000384D
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r1, r0, #30
.L_skip_3:
    add	r0, r2, #0
    bl	F_0809C854
    ldr	r1, =RoomState
    movs	r2, #170
    lsl	r2, r2, #1
    add	r1, r1, r2
    movs	r0, #9
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    pop	{r1}
    bx	r1
    .ltorg
