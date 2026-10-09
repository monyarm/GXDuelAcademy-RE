.file "_F_080E95CC.S"
.thumb
    push	{r4, lr}
    movs	r0, #81
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #80
    bl	IsOccultDuelist
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #5
    movs	r1, #0
    bl	GetDuelStatByType
    add	r4, r0, #0
    movs	r0, #5
    movs	r1, #6
    bl	GetDuelStatByType
    cmn	r4, r0
    beq	.L_skip
    movs	r2, #0
    ldr	r0, =BaseMemoryAddr
    ldr	r3, =0x00005FD4
    add	r1, r0, r3
.L_loop:
    ldrb	r3, [r1, #0]
    lsl	r0, r3, #30
    cmp	r0, #0
    bge	.L_skip
    add	r1, #4
    add	r2, #1
    cmp	r2, #60
    ble	.L_loop
    movs	r0, #81
    b	.L_skip_3
    .ltorg
.L_skip_2:
    movs	r0, #4
    movs	r1, #0
    bl	GetDuelStatByType
    add	r4, r0, #0
    movs	r0, #4
    movs	r1, #6
    bl	GetDuelStatByType
    cmn	r4, r0
    beq	.L_skip
    bl	F_080E95A4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #80
.L_skip_3:
    bl	F_080E6A4C
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
