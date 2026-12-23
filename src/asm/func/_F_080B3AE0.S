.file "_F_080B3AE0.S"
.thumb
F_080B3AE0:
    push	{r4, r5, r6, lr}
    ldr	r2, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r4, r0, #13
    lsr	r0, r4, #28
    ldr	r3, =CARD_LIST_HALF_SIZE
    mul	r0, r3
    add	r0, r0, r2
    ldr	r1, =0x000070C0
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    lsr	r1, r4, #28
    mul	r1, r3
    add	r0, r0, r1
    movs	r3, #150
    lsl	r3, r3, #5
    add	r1, r2, r3
    add	r0, r0, r1
    ldrh	r6, [r0, #0]
    ldr	r1, =CardListScreen
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r3, =0x00001806
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    add	r5, r1, #0
    cmp	r0, #3
    bhi	.L_skip
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    sub	r1, r6, #1
    cmp	r0, r1
    bge	.L_skip
    lsr	r2, r4, #28
    lsl	r2, r2, #2
    add	r2, r2, r5
    lsr	r0, r4, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #22
    lsr	r1, r1, #24
    add	r1, #1
    add	r2, r2, r3
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, =0x0000E188
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r2, r0, #13
    lsr	r0, r2, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r3, =0x00001804
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    sub	r1, r6, #5
    cmp	r0, r1
    blt	.L_skip_3
    movs	r0, #3
    bl	PlaySfx
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_3:
    lsr	r3, r2, #28
    lsl	r3, r3, #2
    add	r3, r3, r5
    lsr	r0, r2, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    add	r3, r3, r1
    add	r0, #1
    ldr	r1, =0x00000FFF
    and	r0, r1
    lsl	r0, r0, #6
    ldr	r1, [r3, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    bl	F_080B3314
.L_skip_2:
    movs	r0, #3
    bl	F_080B8B58
    bl	ShowCardAtCursor
    movs	r0, #0
    bl	PlaySfx
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
