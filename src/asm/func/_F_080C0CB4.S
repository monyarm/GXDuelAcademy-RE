.file "_F_080C0CB4.S"
.thumb
F_080C0CB4:
    push	{r4, r5, lr}
    movs	r4, #0
    bl	F_080B0FB4
    movs	r2, #0
    ldr	r3, =CardListScreen
    movs	r0, #193
    lsl	r0, r0, #5
    add	r5, r3, r0
.L_loop:
    ldr	r1, =CardListScreen_unk_181C_0
    add	r0, r3, r1
    ldr	r0, [r0, #0]
    lsr	r0, r2
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldrb	r0, [r5, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #27
    cmp	r0, r2
    bne	.L_skip_2
    lsl	r1, r4, #1
    add	r1, r1, r4
    lsl	r1, r1, #3
    add	r1, #36
    movs	r2, #192
    lsl	r2, r2, #14
    orr	r1, r2
    bl	F_080C0B00
    b	.L_return
    .ltorg
.L_skip_2:
    add	r0, r4, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
.L_skip:
    add	r2, #1
    cmp	r2, #15
    ble	.L_loop
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
