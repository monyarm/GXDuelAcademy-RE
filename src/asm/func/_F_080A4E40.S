.file "_F_080A4E40.S"
.thumb
F_080A4E40:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r3, =VRAM + 0x7082
    movs	r5, #1
    movs	r0, #0
    movs	r2, #82
    add	r2, r2, r1
    mov	ip, r2
    add	r6, r1, #0
    add	r6, #84
    add	r7, r1, #0
    add	r7, #86
.L_loop_2:
    movs	r2, #0
    add	r4, r0, #1
.L_loop:
    add	r1, r5, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    strh	r1, [r3, #0]
    add	r3, #2
    add	r2, #1
    cmp	r2, #19
    bls	.L_loop
    add	r3, #24
    add	r0, r4, #0
    cmp	r0, #19
    bls	.L_loop_2
    movs	r0, #0
    mov	r1, ip
    strh	r0, [r1, #0]
    strh	r0, [r6, #0]
    strh	r0, [r7, #0]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
