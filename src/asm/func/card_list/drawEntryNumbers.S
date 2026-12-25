.file "drawEntryNumbers.S"
.thumb
DrawEntryNumbers:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =VRAM + 0x1900
    mov	r8, r0
    movs	r1, #128
    lsl	r1, r1, #3
    bl	FastClearMemory
    ldr	r1, =CardListScreen
    ldr	r2, =CardListData
    ldr	r3, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    cmp	r0, #0
    blt	.L_skip
    movs	r7, #0
    mov	sl, r1
    mov	r9, r2
    ldr	r0, =0xFFFFF000
    add	r5, r0, #0
    ldr	r6, =VRAM + 0x1940
.L_loop:
    ldr	r0, =CardListData_tutorial
    add	r0, r9
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, sl
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    add	r4, r0, r7
    add	r0, r4, #0
    movs	r1, #10
    bl	__modsi3
    ldr	r2, =0x000002E6
    add	r1, r0, r2
    orr	r1, r5
    mov	r3, r8
    strh	r1, [r3, #2]
    movs	r1, #188
    lsl	r1, r1, #2
    add	r0, r0, r1
    orr	r0, r5
    strh	r0, [r6, #2]
    cmp	r4, #8
    ble	.L_skip_2
    add	r0, r4, #1
    movs	r1, #10
    bl	__divsi3
    ldr	r2, =0x000002E5
    add	r1, r0, r2
    orr	r1, r5
    mov	r3, r8
    strh	r1, [r3, #0]
    ldr	r1, =0x000002EF
    add	r0, r0, r1
    orr	r0, r5
    strh	r0, [r6, #0]
.L_skip_2:
    add	r6, #128
    movs	r2, #128
    add	r8, r2
    add	r7, #1
    cmp	r7, #4
    ble	.L_loop
.L_skip:
    ldr	r0, =SysState
    movs	r3, #242
    lsl	r3, r3, #1
    add	r1, r0, r3
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
