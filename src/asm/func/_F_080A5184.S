.file "_F_080A5184.S"
.thumb
F_080A5184:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r7, #2
    movs	r2, #150
    lsl	r2, r2, #2
    add	r0, r0, r2
    ldr	r5, =VRAM + 0x7882
    ldrh	r1, [r0, #0]
    cmp	r1, #2
    bne	.L_skip
    add	r5, #4
.L_skip:
    movs	r6, #0
    ldrh	r2, [r0, #0]
    cmp	r6, r2
    bcs	.L_return
    mov	ip, r0
.L_loop_5:
    add	r1, r5, #0
    mov	r2, ip
    ldrh	r0, [r2, #0]
    sub	r0, #1
    movs	r2, #164
    cmp	r6, r0
    bcs	.L_skip_2
    movs	r2, #152
.L_skip_2:
    add	r4, r2, #0
    movs	r3, #0
    add	r5, #10
    add	r6, #1
.L_loop_2:
    movs	r2, #0
.L_loop:
    lsr	r0, r7, #1
    strh	r0, [r1, #0]
    add	r1, #2
    add	r0, r7, #2
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r2, #1
    cmp	r2, #4
    bls	.L_loop
    add	r1, #54
    add	r3, #1
    cmp	r3, #4
    bls	.L_loop_2
    add	r1, r5, #0
    add	r1, #64
    movs	r3, #0
    add	r5, #4
.L_loop_4:
    movs	r2, #0
    add	r3, #1
.L_loop_3:
    lsr	r0, r4, #1
    strh	r0, [r1, #0]
    add	r1, #2
    add	r0, r4, #2
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r2, #1
    cmp	r2, #1
    bls	.L_loop_3
    add	r1, #60
    cmp	r3, #2
    bls	.L_loop_4
    mov	r0, ip
    ldrh	r0, [r0, #0]
    cmp	r6, r0
    bcc	.L_loop_5
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
