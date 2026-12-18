.file "_F_0809FA8C.S"
.thumb
F_0809FA8C:
    .hword 0xB500
    bl	F_080E67A4
    ldr	r2, =RoomState
    movs	r0, #30
    strh	r0, [r2, #18]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r2, r2, r0
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #127
    and	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #1
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
