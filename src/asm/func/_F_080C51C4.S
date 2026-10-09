.file "_F_080C51C4.S"
.thumb
    push	{lr}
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
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    ldr	r0, =0x0200A1D0
    ldr	r0, [r0, #20]
    cmp	r0, #0
    beq	.L_skip_2
    bl	CallFunctionBxR0
    movs	r0, #0
    b	.L_return_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    bl	F_080C5EF8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return_2:
    pop	{r1}
    bx	r1
    push	{lr}
    bl	F_080C4E78
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #1
    b	.L_return_3
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return_3:
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, lr}
    ldr	r2, =D_097F34E8
    ldr	r4, =0x03000040
    movs	r0, #248
    lsl	r0, r0, #1
    add	r5, r4, r0
    ldr	r0, [r5, #0]
    lsl	r1, r0, #10
    lsr	r0, r1, #24
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_4
    lsr	r0, r1, #24
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_5
    movs	r3, #249
    lsl	r3, r3, #1
    add	r2, r4, r3
    ldr	r1, =0xFFFFC03F
    add	r0, r1, #0
    ldrh	r3, [r2, #0]
    and	r0, r3
    strh	r0, [r2, #0]
    ldr	r0, =0x000001F3
    add	r2, r4, r0
    movs	r0, #63
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    movs	r0, #250
    lsl	r0, r0, #1
    add	r2, r4, r0
    movs	r0, #64
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    strb	r0, [r2, #0]
    ldrh	r0, [r2, #0]
    and	r1, r0
    strh	r1, [r2, #0]
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFC03FFF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r3, [r5, #0]
    lsl	r0, r3, #10
    lsr	r0, r0, #24
    add	r0, #1
    movs	r2, #255
    and	r0, r2
    lsl	r0, r0, #14
    and	r1, r3
    orr	r1, r0
    str	r1, [r5, #0]
.L_skip_5:
    movs	r0, #0
    b	.L_return_4
    .ltorg
.L_skip_4:
    .hword 0x2001
.L_return_4:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
