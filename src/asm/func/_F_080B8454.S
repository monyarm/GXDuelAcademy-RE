.file "_F_080B8454.S"
.thumb
F_080B8454:
    push	{lr}
    ldr	r2, =CardListData
    ldr	r1, =0x0000E189
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #5
    beq	.L_skip_2
.L_loop:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_180C_0
    add	r1, r1, r0
    movs	r0, #240
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #96
    bne	.L_loop
    ldr	r1, =CardListData_unk_E188_0
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    mul	r1, r0
    add	r1, r1, r2
    ldr	r0, =0x000070BC
    add	r1, r1, r0
    movs	r0, #15
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #1
    bne	.L_loop
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    bl	F_08085F1C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_return:
    pop	{r1}
    bx	r1
