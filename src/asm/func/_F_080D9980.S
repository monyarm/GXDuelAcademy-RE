.file "_F_080D9980.S"
.thumb
F_080D9980:
    push	{lr}
    ldr	r1, =VRAM + 0x1A10
    movs	r0, #0
    movs	r3, #186
.L_loop_2:
    add	r2, r0, #1
    movs	r0, #19
.L_loop:
    strh	r3, [r1, #0]
    add	r1, #2
    sub	r0, #1
    cmp	r0, #0
    bge	.L_loop
    add	r1, #24
    add	r0, r2, #0
    cmp	r0, #1
    ble	.L_loop_2
    movs	r0, #83
    movs	r1, #11
    bl	F_080D9938
    movs	r0, #151
    movs	r1, #7
    bl	F_080D9938
    movs	r0, #132
    lsl	r0, r0, #1
    ldr	r1, =ShopState
    add	r1, #114
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #23
    lsr	r1, r1, #26
    bl	F_080D9938
    movs	r0, #164
    lsl	r0, r0, #1
    movs	r1, #18
    bl	F_080D9938
    movs	r0, #196
    lsl	r0, r0, #1
    movs	r1, #8
    bl	F_080D9938
    pop	{r0}
    bx	r0
    .ltorg
