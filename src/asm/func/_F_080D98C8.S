.file "_F_080D98C8.S"
.thumb
F_080D98C8:
    push	{lr}
    movs	r0, #83
    movs	r1, #11
    bl	F_080D9874
    movs	r0, #151
    movs	r1, #7
    bl	F_080D9874
    movs	r0, #132
    lsl	r0, r0, #1
    ldr	r1, =ShopState
    add	r1, #114
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #23
    lsr	r1, r1, #26
    bl	F_080D9874
    movs	r0, #164
    lsl	r0, r0, #1
    movs	r1, #18
    bl	F_080D9874
    movs	r0, #196
    lsl	r0, r0, #1
    movs	r1, #8
    bl	F_080D9874
    pop	{r0}
    bx	r0
    .ltorg
