.file "_F_080E3164.S"
.thumb
F_080E3164:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r6, r2, #16
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    mov	ip, r3
    lsl	r2, r0, #16
    lsr	r7, r2, #16
    lsr	r4, r0, #16
    movs	r3, #255
    lsl	r3, r3, #8
    and	r3, r1
    lsl	r1, r1, #8
    ldr	r2, =0xFFFFFE00
    add	r0, r2, #0
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    ldr	r0, =SysState
    movs	r1, #222
    lsl	r1, r1, #1
    add	r1, r1, r0
    mov	r8, r1
    ldr	r1, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #3
    add	r0, r1, r2
    ldrb	r2, [r0, #0]
    cmp	r2, #128
    beq	.L_return
    lsl	r2, r2, #3
    add	r2, r2, r1
    movs	r0, #255
    and	r4, r0
    orr	r3, r4
    movs	r1, #128
    lsl	r1, r1, #6
    add	r0, r1, #0
    orr	r3, r0
    strh	r3, [r2, #0]
    ldr	r3, =0x000001FF
    add	r0, r7, #0
    and	r0, r3
    orr	r0, r5
    mov	r1, ip
    orr	r0, r1
    strh	r0, [r2, #2]
    movs	r1, #192
    lsl	r1, r1, #4
    and	r1, r6
    add	r0, r6, #0
    and	r0, r3
    lsl	r0, r0, #1
    orr	r1, r0
    strh	r1, [r2, #4]
    mov	r2, r8
    ldr	r0, [r2, #0]
    movs	r1, #128
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
