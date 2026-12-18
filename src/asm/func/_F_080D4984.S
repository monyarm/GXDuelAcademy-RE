.file "_F_080D4984.S"
.thumb
F_080D4984:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r4, =CardListScreen + 0x1000
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003F41
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r7, =0x00000A06
    add	r0, r7, #0
    strh	r0, [r1, #0]
    movs	r0, #128
    lsl	r0, r0, #1
    add	r4, r4, r0
    movs	r5, #0
    ldr	r1, =0xFFFFEF00
    add	r6, r4, r1
    ldr	r2, =CardListData + 0xE188
    mov	r8, r2
.L_loop_2:
    add	r0, r4, #0
    movs	r1, #16
    bl	FastClearMemory
    add	r4, #16
    add	r3, r5, #1
    movs	r2, #20
.L_loop:
    mov	r7, r8
    ldr	r0, [r7, #0]
    lsl	r1, r0, #13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r7, =0x00001806
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    cmp	r5, r0
    blt	.L_skip
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    add	r1, r7, #0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    add	r0, #1
    lsl	r0, r0, #1
    cmp	r5, r0
    bge	.L_skip
    movs	r0, #0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #2
.L_skip_2:
    strh	r0, [r4, #0]
    add	r4, #2
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    add	r4, #6
    add	r5, r3, #0
    cmp	r5, #9
    ble	.L_loop_2
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =F_080AD820+1
    str	r0, [r1, #0]
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
