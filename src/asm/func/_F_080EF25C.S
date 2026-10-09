.file "_F_080EF25C.S"
.thumb
    push	{r4, r5, r6, lr}
    bl	F_080EEEB4
    ldr	r0, =0x040000BC
    ldr	r2, =0x0300100C
    str	r2, [r0, #0]
    ldr	r5, =0x03001008
    str	r5, [r0, #4]
    ldr	r4, =0x84400004
    str	r4, [r0, #8]
    ldr	r1, [r0, #8]
    ldr	r1, =0x040000C6
    movs	r6, #136
    lsl	r6, r6, #3
    add	r3, r6, #0
    strh	r3, [r1, #0]
    ldr	r0, [r0, #8]
    add	r1, #2
    add	r2, #32
    str	r2, [r1, #0]
    str	r5, [r1, #4]
    str	r4, [r1, #8]
    ldr	r0, [r1, #8]
    ldr	r0, =0x040000D2
    strh	r3, [r0, #0]
    ldr	r0, [r1, #8]
    ldr	r0, =0x040000C4
    movs	r3, #0
    str	r3, [r0, #0]
    add	r0, #60
    str	r3, [r0, #0]
    ldr	r2, =0x04000200
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FDF7
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =0x04000082
    movs	r2, #136
    lsl	r2, r2, #8
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r0, =0x04000080
    strh	r3, [r0, #0]
    add	r0, #4
    strh	r3, [r0, #0]
    movs	r0, #0
    movs	r1, #0
    movs	r2, #0
    bl	F_080F1BD4
    movs	r0, #1
    movs	r1, #0
    movs	r2, #0
    bl	F_080F1BD4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
