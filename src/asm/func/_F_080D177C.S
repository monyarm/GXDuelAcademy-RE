.file "_F_080D177C.S"
.thumb
F_080D177C:
    push	{r4, lr}
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =UnkRam_0203B630
    ldr	r1, =0x000017AD
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #4
    bne	.L_skip_2
    ldr	r4, =CardListScreen
    ldr	r3, =CardListScreen_unk_1818_0
    add	r4, r4, r3
    movs	r0, #63
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r4, #0]
    bl	F_080B986C
    movs	r0, #1
    ldrb	r3, [r4, #0]
    orr	r0, r3
    strb	r0, [r4, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #1
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
