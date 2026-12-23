.file "_F_080F22C4.S"
.thumb
F_080F22C4:
    push	{r4, r5, lr}
    add	r5, r0, #0
    add	r4, r1, #0
    add	r3, r2, #0
    ldr	r2, .L_F_080F22FC
    ldrh	r0, [r2, #0]
    ldr	r1, .L_pool
    and	r0, r1
    movs	r1, #3
    orr	r0, r1
    strh	r0, [r2, #0]
.L_F_080F22DA:
    sub	r3, #1
    movs	r0, #1
    neg	r0, r0
    cmp	r3, r0
.L_F_080F22E2:
    beq	.L_return
    add	r1, r0, #0
.L_loop:
    ldrb	r0, [r5, #0]
.L_F_080F22E8:
    strb	r0, [r4, #0]
    add	r5, #1
    add	r4, #1
    sub	r3, #1
    cmp	r3, r1
    bne	.L_loop
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_F_080F22FC:
    .word 0x04000204
.L_pool:
    .word 0x0000FFFC
F_080F2304:
    push	{r4, r5, lr}
    add	r5, r0, #0
    add	r3, r1, #0
    sub	r4, r2, #1
    cmp	r2, #0
    beq	.L_F_080F232A
    movs	r2, #1
    neg	r2, r2
.L_loop_2:
    ldrb	r1, [r3, #0]
    ldrb	r0, [r5, #0]
    add	r5, #1
    add	r3, #1
.L_F_080F231C:
    cmp	r1, r0
    beq	.L_skip
.L_F_080F2320:
    sub	r0, r3, #1
    b	.L_return_2
.L_skip:
    sub	r4, #1
    cmp	r4, r2
    bne	.L_loop_2
.L_F_080F232A:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
