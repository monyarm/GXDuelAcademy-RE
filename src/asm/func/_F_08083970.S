.file "_F_08083970.S"
.thumb
F_08083970:
    push	{r4, lr}
    sub	sp, #8
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, =SysState
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r4, #0
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r0, =VRAM + 0xD800
    movs	r1, #160
    lsl	r1, r1, #5
    bl	FastClearMemory
    ldr	r1, =REG_BG0CNT
    ldr	r2, =0x00005E82
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00001D83
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00001B81
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00001C81
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r3, =scene_exodia_head
    str	r4, [sp, #0]
    movs	r0, #30
    str	r0, [sp, #4]
    movs	r0, #0
    movs	r1, #0
    movs	r2, #2
    bl	F_080841EC
    movs	r0, #160
    lsl	r0, r0, #19
    strh	r4, [r0, #0]
    ldr	r2, =UnkRam_0202B4D0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r0, =0xFFFFF00F
    ldrh	r1, [r2, #2]
    and	r0, r1
    strh	r0, [r2, #2]
    ldr	r1, =REG_WIN0V
    movs	r0, #160
    strh	r0, [r1, #0]
    sub	r1, #4
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #8
    movs	r0, #63
    strh	r0, [r1, #0]
    ldr	r0, =REG_WINOUT
    strh	r4, [r0, #0]
    movs	r0, #15
    bl	F_080E6DAC
    add	sp, #8
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
