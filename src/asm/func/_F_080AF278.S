.file "_F_080AF278.S"
.thumb
F_080AF278:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_180C_0
    add	r0, r1, r2
    movs	r2, #30
    ldrb	r0, [r0, #0]
    and	r2, r0
    add	r6, r1, #0
    cmp	r2, #2
    beq	.L_skip
    cmp	r2, #6
    bne	.L_skip_2
    add	r0, r5, #0
    movs	r1, #9
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r5, #0
    movs	r1, #14
    b	.L_skip_3
.L_skip:
    add	r0, r5, #0
    movs	r1, #7
.L_skip_3:
    bl	__modsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r2, r0, #0
    ldr	r3, =0x0000180C
    add	r0, r6, r3
    movs	r1, #30
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_4
    cmp	r1, #6
    bne	.L_skip_5
    add	r0, r2, #0
    add	r0, #36
    b	.L_skip_6
    .ltorg
.L_skip_5:
    add	r0, r2, #0
    add	r0, #56
    b	.L_skip_6
.L_skip_4:
    add	r0, r2, #0
    add	r0, #28
.L_skip_6:
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, r5
    bcc	.L_skip_7
    ldr	r3, =CardListData
    ldr	r7, =2 * CARD_LIST_HALF_SIZE
    add	r3, r3, r7
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    ldr	r1, =0x00001804
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    str	r1, [r0, #0]
    ldr	r1, [r3, #0]
    lsl	r1, r1, #13
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r6
    ldr	r2, =0x00001806
    add	r1, r1, r2
    movs	r2, #255
    and	r2, r5
    lsl	r2, r2, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strh	r0, [r1, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r3, =CardListData
    ldr	r7, =2 * CARD_LIST_HALF_SIZE
    add	r3, r3, r7
    ldr	r1, [r3, #0]
    lsl	r1, r1, #13
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r6
    ldr	r0, =0x00001806
    add	r1, r1, r0
    movs	r2, #255
    and	r2, r4
    lsl	r2, r2, #2
    ldr	r0, =0xFFFFFC03
    ldrh	r7, [r1, #0]
    and	r0, r7
    orr	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, [r3, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r6
    sub	r3, r5, r4
    ldr	r1, =0x00001804
    add	r0, r0, r1
    lsl	r3, r3, #20
    lsr	r3, r3, #14
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    orr	r1, r3
    str	r1, [r0, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
