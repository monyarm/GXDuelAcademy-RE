.file "_F_080DBD08.S"
.thumb
F_080DBD08:
    push	{r4, r5, r6, lr}
    add	r1, r0, #0
    ldr	r4, =SysState
    movs	r0, #224
    lsl	r0, r0, #1
    add	r4, r4, r0
    ldr	r0, [r4, #0]
    movs	r5, #149
    lsl	r5, r5, #3
    add	r3, r0, r5
    ldrh	r6, [r3, #0]
    lsl	r2, r6, #3
    sub	r2, r2, r6
    lsl	r2, r2, #1
    ldr	r3, =0x000004AC
    add	r2, r2, r3
    add	r0, r0, r2
    movs	r2, #14
    bl	LoadDataInWordChuncks
    ldr	r0, [r4, #0]
    add	r0, r0, r5
    ldrh	r1, [r0, #0]
    add	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, [r4, #0]
    add	r1, r1, r5
    movs	r0, #63
    ldrh	r6, [r1, #0]
    and	r0, r6
    strh	r0, [r1, #0]
    bl	F_080DBC70
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
