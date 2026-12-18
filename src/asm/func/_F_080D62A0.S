.file "_F_080D62A0.S"
.thumb
F_080D62A0:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r4, [r0, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    bl	FastModulo
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_return
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080F2574
    lsl	r0, r0, #16
    movs	r2, #224
    lsl	r2, r2, #11
    and	r2, r0
    ldr	r1, =ui_password_ui_password_digits_pal_glow_0
    lsr	r2, r2, #11
    add	r1, r2, r1
    ldr	r0, =OBJ_PLTT + 0x80
    movs	r2, #32
    bl	LoadDataInWordChuncks
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
