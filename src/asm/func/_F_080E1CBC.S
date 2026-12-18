.file "_F_080E1CBC.S"
.thumb
F_080E1CBC:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    add	r4, r2, #0
    ldr	r0, =SysState
    movs	r2, #186
    lsl	r2, r2, #1
    add	r0, r0, r2
    ldrh	r2, [r0, #0]
    movs	r0, #128
    lsl	r0, r0, #5
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip
    add	r0, r5, #0
    add	r2, r4, #0
    bl	LoadDataInWordChuncks
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #128
    lsl	r0, r0, #6
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_2
    lsr	r2, r4, #31
    add	r2, r4, r2
    lsl	r2, r2, #10
    lsr	r2, r2, #11
    add	r0, r1, #0
    add	r1, r5, #0
    bl	F_080F21FC
    b	.L_return
.L_skip_2:
    ldr	r0, =0x000003FF
    cmp	r4, r0
    ble	.L_skip_3
    ldr	r3, =REG_DMA3SAD
    movs	r6, #128
    lsl	r6, r6, #3
    ldr	r0, =0x80000200
    mov	ip, r0
    movs	r7, #128
    lsl	r7, r7, #24
.L_loop_2:
    str	r1, [r3, #0]
    str	r5, [r3, #4]
    mov	r2, ip
    str	r2, [r3, #8]
    ldr	r0, [r3, #8]
    ldr	r0, [r3, #8]
    and	r0, r7
    cmp	r0, #0
    beq	.L_skip_4
    movs	r2, #128
    lsl	r2, r2, #24
.L_loop:
    ldr	r0, [r3, #8]
    and	r0, r2
    cmp	r0, #0
    bne	.L_loop
.L_skip_4:
    ldr	r0, =0xFFFFFC00
    add	r4, r4, r0
    add	r5, r5, r6
    add	r1, r1, r6
    ldr	r0, =0x000003FF
    cmp	r4, r0
    bgt	.L_loop_2
.L_skip_3:
    cmp	r4, #0
    ble	.L_skip_5
    ldr	r2, =REG_DMA3SAD
    str	r1, [r2, #0]
    str	r5, [r2, #4]
    lsr	r0, r4, #31
    add	r0, r4, r0
    asr	r0, r0, #1
    movs	r1, #128
    lsl	r1, r1, #24
    orr	r0, r1
    str	r0, [r2, #8]
    ldr	r0, [r2, #8]
.L_skip_5:
    ldr	r2, =REG_DMA3SAD
    ldr	r0, [r2, #8]
    movs	r1, #128
    lsl	r1, r1, #24
    cmp	r0, #0
    bge	.L_return
.L_loop_3:
    ldr	r0, [r2, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop_3
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
