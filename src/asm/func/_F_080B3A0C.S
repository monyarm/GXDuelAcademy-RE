.file "_F_080B3A0C.S"
.thumb
F_080B3A0C:
    push	{r4, lr}
    ldr	r4, =CardListScreen
    ldr	r0, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r1, r0, #13
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r2, =0x00001806
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    lsr	r2, r1, #28
    lsl	r2, r2, #2
    add	r2, r2, r4
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r3, =0x00001806
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #22
    lsr	r1, r1, #24
    sub	r1, #1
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
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #3
    bl	F_080E6D88
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    lsr	r3, r1, #28
    lsl	r3, r3, #2
    add	r3, r3, r4
    lsr	r0, r1, #28
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #20
    sub	r0, #1
    add	r3, r3, r1
    lsl	r0, r0, #20
    lsr	r0, r0, #14
    ldr	r1, [r3, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #0]
    bl	F_080B3230
.L_skip_2:
    movs	r0, #2
    bl	F_080B8B58
    bl	F_080B9B90
    movs	r0, #0
    bl	F_080E6D88
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
