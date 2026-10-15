.file "_F_080BAF38.S"
.thumb
    push	{lr}
    ldr	r0, =OBJ_VRAM + 0x2B40
    ldr	r1, =ui_hand_cursor
    movs	r2, #4
    movs	r3, #8
    bl	F_080E3D74
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
