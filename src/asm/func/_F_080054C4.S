.file "_F_080054C4.S"
.thumb
F_080054C4:
    push	{r4, r5, lr}
    ldr	r2, =D_097D7CD4
    ldr	r5, =SysState
    movs	r0, #138
    lsl	r0, r0, #2
    add	r4, r5, r0
    ldr	r0, [r4, #0]
    lsl	r1, r0, #14
    lsr	r0, r1, #24
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip
    lsr	r0, r1, #24
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    ldr	r2, =0x0000022A
    add	r1, r5, r2
    ldr	r0, =0xFFFFFC03
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
.L_skip_2:
    ldr	r1, =PlayerDuelData
    ldr	r0, =0x00005630
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, [r4, #0]
    movs	r0, #255
    lsl	r0, r0, #10
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    lsl	r0, r1, #14
    lsr	r0, r0, #24
    cmp	r0, #2
    bhi	.L_skip_3
    ldr	r0, =0xFFFC03FF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #5
    orr	r0, r1
    str	r0, [r4, #0]
    ldr	r2, =0x0000022A
    add	r1, r5, r2
    ldr	r0, =0xFFFFFC03
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
.L_skip_3:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    bl	F_08029430
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
