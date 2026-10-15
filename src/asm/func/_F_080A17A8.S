.file "_F_080A17A8.S"
.thumb
    push	{r4, r5, lr}
    sub	sp, #8
    ldr	r5, =UnkRam_030030D0
    movs	r1, #212
    lsl	r1, r1, #1
    add	r0, r5, #0
    bl	CallsFastClearMemory
    add	r0, r5, #0
    add	r0, #8
    ldr	r1, =ScreenWork
    movs	r4, #0
    str	r4, [sp, #0]
    movs	r2, #15
    str	r2, [sp, #4]
    movs	r2, #0
    movs	r3, #64
    bl	F_080BD394
    strh	r4, [r5, #0]
    strh	r4, [r5, #2]
    add	sp, #8
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
