.file "_F_080D7AFC.S"
.thumb
F_080D7AFC:
    push	{r4, lr}
    ldr	r0, =ShopState
    add	r4, r0, #0
    add	r4, #114
    ldrb	r0, [r4, #0]
    lsl	r2, r0, #29
    lsr	r2, r2, #30
    movs	r0, #32
    movs	r1, #80
    movs	r3, #100
    bl	F_080D7978
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #29
    lsr	r0, r0, #30
    add	r1, r0, #3
    add	r2, r1, #0
    asr	r2, r2, #2
    lsl	r2, r2, #2
    sub	r2, r1, r2
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #76
    movs	r1, #24
    movs	r3, #50
    bl	F_080D7978
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #29
    lsr	r0, r0, #30
    add	r1, r0, #1
    add	r2, r1, #0
    asr	r2, r2, #2
    lsl	r2, r2, #2
    sub	r2, r1, r2
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r0, #76
    movs	r1, #136
    movs	r3, #50
    bl	F_080D7978
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
