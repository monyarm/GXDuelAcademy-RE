.file "_F_080AFDE0.S"
.thumb
F_080AFDE0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r3, =CardListScreen + 0xC8C
    movs	r4, #0
    ldr	r0, =SysState
    mov	r8, r0
    ldr	r7, =0x000090AA
    mov	ip, r7
    movs	r6, #0
    add	r2, r3, #0
    add	r2, #64
    ldr	r0, =0x000090AB
    mov	r9, r0
    add	r1, r5, r1
.L_loop:
    cmp	r4, r5
    bge	.L_skip
    mov	r7, ip
    strh	r7, [r3, #0]
    mov	r0, r9
    strh	r0, [r2, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    cmp	r4, r1
    bge	.L_skip_3
    ldr	r7, =0x000090AC
    add	r0, r7, #0
    strh	r0, [r3, #0]
    add	r7, #1
    add	r0, r7, #0
    strh	r0, [r2, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    strh	r6, [r3, #0]
    strh	r6, [r2, #0]
.L_skip_2:
    add	r2, #2
    add	r3, #2
    add	r4, #1
    cmp	r4, #2
    ble	.L_loop
    movs	r1, #242
    lsl	r1, r1, #1
    add	r1, r8
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =F_080AD820+1
    str	r0, [r1, #0]
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
