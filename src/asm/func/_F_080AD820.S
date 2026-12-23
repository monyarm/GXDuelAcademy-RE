.file "_F_080AD820.S"
.thumb
.thumb_func
.type F_080AD820, %function
F_080AD820:
    push	{r4, r5, lr}
    movs	r0, #192
    lsl	r0, r0, #19
    ldr	r4, =CardListScreen
    movs	r5, #128
    lsl	r5, r5, #4
    add	r1, r4, #0
    add	r2, r5, #0
    bl	F_080E1C9C
    ldr	r0, =VRAM + 0x800
    add	r1, r4, r5
    add	r2, r5, #0
    bl	F_080E1C9C
    ldr	r0, =VRAM + 0x1000
    movs	r1, #128
    lsl	r1, r1, #5
    add	r4, r4, r1
    add	r1, r4, #0
    add	r2, r5, #0
    bl	F_080E1C9C
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r0, r0, r2
    movs	r1, #0
    str	r1, [r0, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
