.file "_F_0809F960.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    ldr	r1, =0x03001820
    movs	r0, #170
    lsl	r0, r0, #1
    add	r6, r1, r0
    ldrb	r3, [r6, #0]
    movs	r0, #1
    and	r0, r3
    add	r4, r1, #0
    ldr	r5, =0x03000040
    ldr	r1, =D_097EDA38
    mov	ip, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =0x000001F3
    add	r2, r5, r0
    movs	r0, #63
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #64
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r2, #250
    lsl	r2, r2, #1
    add	r1, r5, r2
    movs	r0, #64
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #3
    neg	r0, r0
    and	r0, r3
    movs	r1, #127
    and	r0, r1
    strb	r0, [r6, #0]
    movs	r1, #0
    movs	r2, #0
    add	r0, r4, #0
    add	r0, #20
.L_loop:
    strh	r2, [r0, #0]
    add	r0, #2
    add	r1, #1
    cmp	r1, #7
    bls	.L_loop
    movs	r3, #170
    lsl	r3, r3, #1
    add	r1, r4, r3
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    add	r0, r5, #0
    ldr	r3, =0x000001F3
    add	r7, r0, r3
    ldrb	r2, [r7, #0]
    lsr	r1, r2, #6
    add	r3, #1
    add	r4, r0, r3
    movs	r6, #63
    add	r0, r6, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    lsl	r0, r0, #2
    orr	r0, r1
    lsl	r0, r0, #2
    add	r0, ip
    ldr	r0, [r0, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldrb	r3, [r7, #0]
    lsr	r0, r3, #6
    add	r1, r6, #0
    ldrb	r2, [r4, #0]
    and	r1, r2
    lsl	r1, r1, #2
    orr	r1, r0
    add	r1, #1
    movs	r2, #3
    and	r2, r1
    lsl	r2, r2, #6
    add	r0, r6, #0
    and	r0, r3
    orr	r0, r2
    strb	r0, [r7, #0]
    lsr	r1, r1, #2
    and	r1, r6
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r4, #0]
    and	r0, r1
    strh	r0, [r4, #0]
    ldr	r0, [r4, #0]
    ldr	r1, =0xFFC03FFF
    and	r0, r1
    str	r0, [r4, #0]
.L_skip_2:
    ldrb	r7, [r7, #0]
    lsr	r1, r7, #6
    add	r0, r6, #0
    ldrb	r4, [r4, #0]
    and	r0, r4
    lsl	r0, r0, #2
    orr	r0, r1
    cmp	r0, #6
    beq	.L_skip_3
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    .hword 0xF7FC
    .hword 0xFAE6, 0xF001   @ ssax	r0, r6, r1
    .hword 0xFED6, 0x23F9   @ mrc2	3, 6, r2, cr6, cr9, {7}
    lsl	r3, r3, #1
    add	r2, r5, r3
    ldr	r0, =0xFFFFC03F
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r3, #224
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    .hword 0xB500
    bl	F_080E67A4
    ldr	r2, =0x03001820
    movs	r0, #30
    strh	r0, [r2, #18]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r2, r2, r0
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #127
    and	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #1
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
