.file "_F_0809C9A8.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    ldr	r0, =0x0600C020
    ldr	r1, =message_window_set
    lsl	r4, r4, #2
    add	r1, r4, r1
    ldr	r2, [r1, #0]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    ldr	r0, =0x0600F5C0
    ldr	r1, =message_window_set + 8
    add	r1, r4, r1
    ldr	r2, [r1, #0]
    add	r1, r2, #4
    ldr	r2, [r2, #0]
    bl	LoadDataInWordChuncks
    ldr	r0, =0x050001C0
    ldr	r1, =message_window_set + 4
    add	r4, r4, r1
    ldr	r1, [r4, #0]
    movs	r2, #32
    bl	F_080E1CBC
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
