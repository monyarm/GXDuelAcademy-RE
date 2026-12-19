.file "_F_080B7B20.S"
.thumb
F_080B7B20:
    push	{r4, r5, r6, r7, lr}
    ldr	r1, =CardListData
    movs	r4, #1
    ldr	r7, =CardListScreen
    ldr	r2, =0x00001821
    add	r0, r7, r2
    ldrb	r0, [r0, #0]
    lsl	r6, r0, #26
    ldr	r0, =CardListData_unk_E18C
    add	r1, r1, r0
    ldrh	r5, [r1, #0]
.L_loop:
    lsr	r0, r6, #28
    sub	r0, r0, r4
    add	r0, #12
    movs	r1, #12
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    add	r0, r5, #0
    asr	r0, r2
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    add	r0, r2, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r4, #1
    cmp	r4, #11
    ble	.L_loop
    ldr	r1, =0x00001821
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
