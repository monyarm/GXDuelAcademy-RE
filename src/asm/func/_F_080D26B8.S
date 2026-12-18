.file "_F_080D26B8.S"
.thumb
F_080D26B8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	ip, r1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    movs	r3, #0
    cmp	r6, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    movs	r4, #0
    cmp	r3, r6
    bge	.L_skip_2
    ldr	r0, =BaseMemoryAddr
    mov	r8, r0
    ldr	r7, =UnkRam_0203CD64
.L_loop_2:
    lsl	r0, r4, #1
    add	r0, ip
    ldrh	r2, [r0, #0]
    sub	r1, r2, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r8
    ldrh	r1, [r0, #4]
    lsr	r0, r1, #3
    lsl	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r3, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r4, #1
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r1, #0
    ldr	r5, =UnkRam_0203B630
    add	r4, #1
    ldrh	r0, [r7, #0]
    cmp	r1, r0
    bge	.L_skip_4
    ldr	r0, [r5, #0]
    b	.L_skip_5
    .ltorg
.L_loop:
    add	r1, #1
    ldrh	r0, [r7, #0]
    cmp	r1, r0
    bge	.L_skip_4
    lsl	r0, r1, #2
    add	r0, r0, r5
    ldr	r0, [r0, #0]
.L_skip_5:
    lsl	r0, r0, #10
    lsr	r0, r0, #19
    cmp	r0, r2
    bne	.L_loop
    add	r0, r3, #1
    lsl	r0, r0, #16
    lsr	r3, r0, #16
.L_skip_4:
    cmp	r4, r6
    blt	.L_loop_2
.L_skip_2:
    movs	r0, #100
    mul	r0, r3
    add	r1, r6, #0
    bl	F_080F240C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
