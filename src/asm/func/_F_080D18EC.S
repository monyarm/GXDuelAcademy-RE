.file "_F_080D18EC.S"
.thumb
F_080D18EC:
    .hword 0xB510
    bl	F_080D3BBC
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r3, r4, #0
    cmp	r4, #0
    beq	.L_skip_5
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_1818_0
    add	r1, r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FEFF
    and	r0, r1
    strh	r0, [r2, #0]
.L_skip_5:
    ldr	r1, =PackOpening
    ldr	r0, =0x000017A5
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    bl	F_080B3884
    bl	F_080B002C
    bl	F_080D2BE8
    bl	DrawPackOpeningList
    add	r0, r4, #0
    b	.L_return_3
    .ltorg
.L_skip_6:
    add	r0, r3, #0
.L_return_3:
    pop	{r4}
    pop	{r1}
    bx	r1
