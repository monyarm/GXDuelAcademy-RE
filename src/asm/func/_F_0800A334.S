.file "_F_0800A334.S"
.thumb
    push	{r4, lr}
    add	r2, r0, #0
    add	r4, r1, #0
    cmp	r2, #0
    beq	.L_skip
    ldr	r0, =DuelState + 0x10
    add	r1, r2, #0
    movs	r2, #4
    bl	LoadDataInWordChuncks
.L_skip:
    cmp	r4, #0
    beq	.L_skip_2
    ldr	r0, =DuelState + 0x14
    add	r1, r4, #0
    movs	r2, #4
    bl	LoadDataInWordChuncks
.L_skip_2:
    ldr	r0, =DuelState
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_0800A31C
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
