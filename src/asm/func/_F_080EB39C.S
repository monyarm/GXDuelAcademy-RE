.file "_F_080EB39C.S"
.thumb
F_080EB39C:
    push	{r4, r5, lr}
    ldr	r0, =SysState
    movs	r1, #226
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    cmp	r5, #0
    bne	.L_skip
    b	.L_return
.L_skip:
    ldrh	r2, [r5, #0]
    lsl	r0, r2, #4
    b	.L_skip_2
    .ltorg
.L_loop_3:
    ldrh	r1, [r1, #0]
    movs	r0, #48
    and	r0, r1
    cmp	r0, #16
    beq	.L_skip_3
    cmp	r0, #16
    ble	.L_skip_4
    cmp	r0, #32
    beq	.L_skip_5
    cmp	r0, #48
    beq	.L_skip_6
.L_skip_4:
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, [r4, #0]
    ldr	r1, [r4, #4]
    ldr	r2, [r4, #8]
    lsl	r2, r2, #9
    lsr	r2, r2, #11
    movs	r3, #128
    lsl	r3, r3, #19
    orr	r2, r3
    bl	F_080F21FC
    b	.L_skip_8
.L_skip_7:
    ldr	r0, [r4, #0]
    ldr	r1, [r4, #4]
    ldr	r2, [r4, #8]
    lsl	r2, r2, #10
    lsr	r2, r2, #11
    bl	F_080F21FC
    b	.L_skip_8
.L_skip_3:
    ldr	r0, [r4, #0]
    ldr	r1, [r4, #4]
    ldr	r2, [r4, #8]
    lsl	r2, r2, #9
    lsr	r2, r2, #11
    bl	BiosChecksum
    b	.L_skip_8
.L_skip_5:
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r2, =REG_DMA3SAD
    ldr	r0, [r4, #0]
    str	r0, [r2, #0]
    ldr	r0, [r4, #4]
    str	r0, [r2, #4]
    ldr	r0, [r4, #8]
    lsr	r0, r0, #2
    movs	r1, #132
    lsl	r1, r1, #24
    b	.L_skip_10
    .ltorg
.L_skip_9:
    ldr	r2, =REG_DMA3SAD
    ldr	r0, [r4, #0]
    str	r0, [r2, #0]
    ldr	r0, [r4, #4]
    str	r0, [r2, #4]
    ldr	r0, [r4, #8]
    lsr	r0, r0, #1
    movs	r1, #128
    lsl	r1, r1, #24
.L_skip_10:
    orr	r0, r1
    str	r0, [r2, #8]
    ldr	r0, [r2, #8]
    ldr	r2, =REG_DMA3SAD
    ldr	r0, [r2, #8]
    movs	r1, #128
    lsl	r1, r1, #24
    cmp	r0, #0
    bge	.L_skip_8
.L_loop:
    ldr	r0, [r2, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #64
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r2, =REG_DMA0SAD
    ldr	r0, [r4, #0]
    str	r0, [r2, #0]
    ldr	r0, [r4, #4]
    str	r0, [r2, #4]
    ldr	r0, [r4, #8]
    lsr	r0, r0, #2
    movs	r1, #132
    lsl	r1, r1, #24
    b	.L_skip_12
    .ltorg
.L_skip_11:
    ldr	r2, =REG_DMA0SAD
    ldr	r0, [r4, #0]
    str	r0, [r2, #0]
    ldr	r0, [r4, #4]
    str	r0, [r2, #4]
    ldr	r0, [r4, #8]
    lsr	r0, r0, #1
    movs	r1, #128
    lsl	r1, r1, #24
.L_skip_12:
    orr	r0, r1
    str	r0, [r2, #8]
    ldr	r0, [r2, #8]
    ldr	r2, =REG_DMA0SAD
    ldr	r0, [r2, #8]
    movs	r1, #128
    lsl	r1, r1, #24
    cmp	r0, #0
    bge	.L_skip_8
.L_loop_2:
    ldr	r0, [r2, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop_2
.L_skip_8:
    ldr	r1, [r4, #12]
    movs	r0, #1
    ldrh	r2, [r1, #0]
    orr	r0, r2
    strh	r0, [r1, #0]
    movs	r0, #0
    str	r0, [r4, #0]
    str	r0, [r4, #4]
    str	r0, [r4, #8]
    str	r0, [r4, #12]
    ldrh	r0, [r5, #0]
    add	r0, #1
    strh	r0, [r5, #0]
    lsl	r0, r0, #4
.L_skip_2:
    add	r0, #4
    add	r4, r5, r0
    ldr	r0, [r4, #8]
    cmp	r0, #0
    beq	.L_return
    ldr	r1, [r4, #12]
    movs	r0, #2
    ldrh	r2, [r1, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_13
    b	.L_loop_3
.L_skip_13:
    ldr	r0, =REG_VCOUNT
    ldrh	r0, [r0, #0]
    cmp	r0, #159
    bls	.L_return
    b	.L_loop_3
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
