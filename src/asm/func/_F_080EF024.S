.file "_F_080EF024.S"
.thumb
F_080EF024:
    push	{r4, r5, r6, lr}
    ldr	r2, =REG_IE
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FDF7
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =REG_DMA1SAD
    ldr	r2, =UnkRam_0300100C
    str	r2, [r0, #0]
    ldr	r5, =UnkRam_03001008
    str	r5, [r0, #4]
    ldr	r4, =0x84400004
    str	r4, [r0, #8]
    ldr	r1, [r0, #8]
    ldr	r1, =REG_DMA1CNT_H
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
    ldr	r0, =REG_DMA2CNT_H
    strh	r3, [r0, #0]
    ldr	r0, [r1, #8]
    ldr	r0, =REG_DMA1CNT_L
    movs	r1, #0
    str	r1, [r0, #0]
    ldr	r2, =REG_SOUNDCNT_X
    movs	r0, #128
    strh	r0, [r2, #0]
    ldr	r0, =REG_SOUNDCNT_L
    strh	r1, [r0, #0]
    sub	r2, #2
    movs	r3, #136
    lsl	r3, r3, #8
    add	r0, r3, #0
    strh	r0, [r2, #0]
    ldr	r0, =REG_SOUND1CNT_L
    strh	r1, [r0, #0]
    add	r0, #2
    strh	r1, [r0, #0]
    add	r0, #2
    movs	r6, #128
    lsl	r6, r6, #8
    add	r2, r6, #0
    strh	r2, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r2, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
    add	r0, #2
    strh	r1, [r0, #0]
    add	r0, #2
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
    bl	F_080EEEB4
    movs	r1, #8
    ldr	r3, =REG_FIFO_A
    movs	r0, #0
    ldr	r2, =REG_FIFO_B
.L_loop:
    str	r0, [r3, #0]
    str	r0, [r2, #0]
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop
    ldr	r1, =REG_DMA1SAD
    ldr	r2, =UnkRam_0300100C
    str	r2, [r1, #0]
    ldr	r0, =REG_FIFO_A
    str	r0, [r1, #4]
    ldr	r0, =0xF6000004
    str	r0, [r1, #8]
    ldr	r0, [r1, #8]
    add	r1, #12
    add	r2, #32
    str	r2, [r1, #0]
    ldr	r0, =REG_FIFO_B
    str	r0, [r1, #4]
    ldr	r0, =0xB6000004
    str	r0, [r1, #8]
    ldr	r0, [r1, #8]
    ldr	r2, =REG_IE
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =SoundDriver
    ldr	r6, =SoundDriver_unk_38A
    add	r0, r0, r6
    ldrb	r0, [r0, #0]
    bl	F_080EEFC0
    ldr	r1, =REG_SOUNDCNT_L
    ldr	r2, =0x0000BB77
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x0000A90E
    add	r0, r3, #0
    strh	r0, [r1, #0]
    movs	r0, #1
    bl	F_080EEF60
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
