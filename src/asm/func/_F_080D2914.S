.file "_F_080D2914.S"
.thumb
    push	{r4, r5, r6, lr}
    ldr	r4, =0xFFFFFC00
    add	sp, r4
    movs	r4, #0
    ldr	r1, =ShopState
    ldr	r0, =UnkRam_0203B630
    movs	r2, #186
    lsl	r2, r2, #5
    add	r6, r0, r2
    add	r5, r1, #6
.L_loop:
    ldrh	r0, [r5, #0]
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    mov	r1, sp
    bl	F_080BE32C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r1, sp
    bl	F_080D26B8
    strh	r0, [r6, #0]
.L_skip:
    add	r6, #2
    add	r5, #2
    add	r4, #1
    cmp	r4, #47
    ble	.L_loop
    movs	r3, #128
    lsl	r3, r3, #3
    add	sp, r3
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
