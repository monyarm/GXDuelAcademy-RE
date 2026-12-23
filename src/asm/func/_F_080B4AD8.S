.file "_F_080B4AD8.S"
.thumb
F_080B4AD8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r7, =CardListScreen
    ldr	r1, =CardListScreen_unk_1818_0
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    cmp	r0, #0
    bne	.L_skip
    ldr	r0, =0x0000180D
    add	r0, r0, r7
    mov	r8, r0
    ldrb	r6, [r0, #0]
    movs	r0, #4
    and	r0, r6
    cmp	r0, #0
    beq	.L_skip_2
    sub	r1, #10
    add	r5, r7, r1
    ldrh	r3, [r5, #0]
    lsl	r2, r3, #23
    lsr	r0, r2, #25
    add	r0, #1
    movs	r1, #127
    and	r0, r1
    lsl	r0, r0, #2
    ldr	r1, =0xFFFFFE03
    mov	ip, r1
    mov	r4, ip
    and	r4, r3
    orr	r4, r0
    strh	r4, [r5, #0]
    lsr	r2, r2, #25
    cmp	r2, #16
    bls	.L_skip_2
    movs	r0, #5
    neg	r0, r0
    and	r0, r6
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    mov	r1, r8
    strb	r0, [r1, #0]
    mov	r0, ip
    and	r4, r0
    strh	r4, [r5, #0]
    ldr	r1, =CardListScreen_unk_180C_0
    add	r2, r7, r1
    ldr	r0, [r2, #0]
    ldr	r1, =~CardListScreen_unk_180C_11_MASK
    and	r0, r1
    str	r0, [r2, #0]
    movs	r0, #13
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
.L_skip_2:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
