.file "_F_08088D08.S"
.thumb
F_08088D08:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =CardListScreen + 0x800
    add	r5, #46
    ldr	r7, =0x000090A5
    movs	r4, #0
    ldr	r0, =SysState
    mov	ip, r0
    ldr	r6, =CardListParams
.L_loop:
    cmp	r4, #7
    bne	.L_skip
    add	r5, #50
.L_skip:
    ldr	r0, [r6, #0]
    lsl	r2, r0, #11
    ldrh	r0, [r6, #0]
    lsl	r3, r0, #21
    lsr	r1, r2, #22
    lsr	r0, r3, #22
    cmp	r1, r0
    bcc	.L_skip_2
    add	r0, r1, #0
    lsr	r1, r3, #22
    sub	r0, r0, r1
    cmp	r4, r0
    bge	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r4, #0
    blt	.L_skip_4
.L_skip_3:
    ldr	r7, =0x000092DC
.L_skip_4:
    ldr	r0, [r6, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #22
    cmp	r4, r0
    blt	.L_skip_5
    movs	r7, #0
.L_skip_5:
    strh	r7, [r5, #0]
    add	r5, #2
    add	r4, #1
    cmp	r4, #13
    ble	.L_loop
    movs	r1, #242
    lsl	r1, r1, #1
    add	r1, ip
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
