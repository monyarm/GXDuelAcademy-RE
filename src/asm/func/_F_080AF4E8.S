.file "_F_080AF4E8.S"
.thumb
F_080AF4E8:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    cmp	r6, #0
    beq	.L_skip
    ldr	r3, =REG_IME
    movs	r5, #0
    strh	r5, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =IrqHandlerTable
    ldr	r0, =F_080AF5D8+1
    str	r0, [r1, #4]
    movs	r4, #1
    strh	r4, [r3, #0]
    strh	r5, [r3, #0]
    ldrh	r0, [r2, #0]
    movs	r1, #2
    orr	r0, r1
    strh	r0, [r2, #0]
    strh	r4, [r3, #0]
    ldr	r3, =CardListScreen
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r3, =REG_IME
    strh	r6, [r3, #0]
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FFFD
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r4, #1
    strh	r4, [r3, #0]
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_unk_1818_0
    add	r1, r2, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r3, r2, #0
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003F41
    add	r0, r2, #0
    strh	r0, [r1, #0]
.L_skip_3:
    ldr	r1, =REG_BG0CNT
    ldrh	r2, [r1, #0]
    ldr	r0, =0x0000FFFC
    and	r0, r2
    strh	r0, [r1, #0]
    ldrh	r0, [r1, #0]
    orr	r0, r4
    strh	r0, [r1, #0]
.L_skip_2:
    ldr	r1, =REG_BG0HOFS
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r4, =0x000018D8
    add	r2, r3, r4
    movs	r0, #1
    add	r1, r6, #0
    and	r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r4, [r2, #0]
    and	r0, r4
    orr	r0, r1
    movs	r1, #126
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #127
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r2, =0x000018DA
    add	r0, r3, r2
    strb	r7, [r0, #0]
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
