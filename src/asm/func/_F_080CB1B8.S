.file "_F_080CB1B8.S"
.thumb
F_080CB1B8:
    push	{r4, r5, lr}
    add	r2, r0, #0
    movs	r5, #0
    ldr	r1, =BaseMemoryAddr
    ldr	r0, =0x00006104
    add	r1, r1, r0
    ldr	r0, =0x0000FFF9
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #1
    bne	.L_skip
    cmp	r2, #25
    bne	.L_skip
    movs	r0, #10
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #1
    movs	r1, #1
    bl	GetDuelStatByType
    add	r4, r0, #0
    movs	r0, #1
    movs	r1, #6
    bl	GetDuelStatByType
    lsr	r0, r0, #1
    cmp	r4, r0
    bls	.L_skip
    ldr	r5, =0x00000255
.L_skip:
    cmp	r5, #0
    bne	.L_skip_2
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =0x00004CE8
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #26
    lsr	r0, r1, #28
    cmp	r0, #2
    bhi	.L_skip_3
    movs	r5, #10
    b	.L_skip_2
    .ltorg
.L_skip_3:
    lsr	r0, r1, #28
    movs	r5, #22
    cmp	r0, #10
    bhi	.L_skip_2
    movs	r5, #16
.L_skip_2:
    add	r0, r5, #0
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
