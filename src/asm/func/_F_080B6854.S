.file "_F_080B6854.S"
.thumb
F_080B6854:
    push	{r4, lr}
    lsl	r0, r0, #18
    lsr	r0, r0, #16
    ldr	r3, =CardListScreen
    ldr	r1, =CardListScreen_unk_18EA_0
    add	r3, r3, r1
    movs	r1, #15
    add	r2, r0, #0
    and	r2, r1
    movs	r1, #16
    neg	r1, r1
    ldrb	r4, [r3, #0]
    and	r1, r4
    orr	r1, r2
    strb	r1, [r3, #0]
    ldr	r2, =REG_BLDCNT
    ldr	r3, =0x00000FDF
    add	r1, r3, #0
    strh	r1, [r2, #0]
    ldr	r1, =REG_BLDY
    strh	r0, [r1, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
