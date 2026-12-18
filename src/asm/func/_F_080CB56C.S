.file "_F_080CB56C.S"
.thumb
F_080CB56C:
    push	{r4, lr}
    movs	r2, #0
    ldr	r3, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r4, r0, #26
    ldr	r0, =0x00004D70
    add	r1, r3, r0
    movs	r0, #4
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r2, #155
    lsl	r2, r2, #1
.L_skip:
    cmp	r2, #0
    bne	.L_skip_2
    ldr	r0, =0x000060F8
    add	r1, r3, r0
    ldr	r0, =0x0000FFF9
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip_3
    movs	r2, #146
    lsl	r2, r2, #2
.L_skip_3:
    cmp	r2, #0
    bne	.L_skip_2
    lsr	r0, r4, #28
    cmp	r0, #2
    bhi	.L_skip_4
    movs	r2, #210
    b	.L_skip_2
    .ltorg
.L_skip_4:
    lsr	r0, r4, #28
    cmp	r0, #10
    bhi	.L_skip_2
    movs	r2, #216
.L_skip_2:
    add	r0, r2, #0
    pop	{r4}
    pop	{r1}
    bx	r1
