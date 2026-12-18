.file "_F_080F1058.S"
.thumb
F_080F1058:
    push	{r4, lr}
    add	r2, r0, #0
    ldr	r3, .L_pool
    cmp	r1, #127
    ble	.L_skip
    movs	r1, #127
.L_skip:
    movs	r4, #222
    lsl	r4, r4, #2
    add	r0, r3, r4
    strh	r1, [r0, #0]
    ldr	r1, .L_pool_2
    add	r0, r3, r1
    strh	r2, [r0, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
.L_pool:
    .word SoundDriver
.L_pool_2:
    .word 0x0000037A
    push	{lr}
    bl	F_080F0F94
    bl	F_080F091C
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
