.file "_F_08058DD4.S"
.thumb
    push	{r4, r5, lr}
    add	r2, r0, #0
    add	r5, r1, #0
    cmp	r2, #0
    bne	.L_skip
    ldr	r4, =UnkRam_0202048C
    add	r0, r4, #0
    movs	r1, #24
    bl	FastClearMemory
    add	r4, #24
    add	r0, r4, #0
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r4, =UnkRam_0202048C
    add	r0, r4, #0
    add	r1, r2, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    cmp	r5, #0
    bne	.L_skip_3
    add	r0, r4, #0
    add	r0, #24
.L_skip_2:
    movs	r1, #24
    bl	FastClearMemory
    b	.L_return
    .ltorg
.L_skip_3:
    add	r0, r4, #0
    add	r0, #24
    add	r1, r5, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
