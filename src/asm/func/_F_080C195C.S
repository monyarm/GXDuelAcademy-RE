.file "_F_080C195C.S"
.thumb
F_080C195C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r2, =CardListScreen + 0x1000
    ldr	r1, =REG_BLDCNT
    ldr	r3, =0x00003F41
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r7, =0x00000A06
    add	r0, r7, #0
    strh	r0, [r1, #0]
    movs	r0, #128
    lsl	r0, r0, #1
    add	r2, r2, r0
    movs	r3, #0
    ldr	r1, =0xFFFFEF00
    add	r6, r2, r1
    ldr	r7, =SysState
    mov	r8, r7
    mov	ip, r6
    ldr	r0, =CardListData + 0xE188
    mov	r9, r0
.L_loop_2:
    add	r5, r3, #1
    movs	r4, #28
.L_loop:
    mov	r1, r9
    ldr	r0, [r1, #0]
    lsl	r1, r0, #13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, ip
    ldr	r7, =0x00001806
    add	r0, r0, r7
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    cmp	r3, r0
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
    cmp	r3, r0
    bge	.L_skip
    movs	r0, #0
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #2
.L_skip_2:
    strh	r0, [r2, #0]
    add	r2, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    add	r2, #6
    add	r3, r5, #0
    cmp	r3, #9
    ble	.L_loop_2
    movs	r1, #242
    lsl	r1, r1, #1
    add	r1, r8
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
