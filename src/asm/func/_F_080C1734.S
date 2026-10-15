.file "_F_080C1734.S"
.thumb
    push	{r4, r5, r6, lr}
    ldr	r0, =CardListData
    ldr	r1, =0x000070C0
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r6, r0, #24
    movs	r4, #0
    movs	r5, #128
.L_loop:
    add	r0, r6, r4
    movs	r1, #3
    bl	F_080F24A4
    add	r2, r0, #0
    lsl	r2, r2, #16
    movs	r0, #128
    lsl	r0, r0, #13
    orr	r0, r5
    lsr	r2, r2, #15
    movs	r3, #179
    lsl	r3, r3, #2
    add	r2, r2, r3
    movs	r3, #224
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #64
    bl	F_080E2DF4
    add	r5, #40
    add	r4, #1
    cmp	r4, #2
    ble	.L_loop
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
