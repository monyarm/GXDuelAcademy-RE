.file "_F_080EF164.S"
.thumb
F_080EF164:
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    ldr	r2, =REG_SOUNDBIAS
    ldrh	r1, [r2, #0]
    ldr	r0, =0x00003FFF
    and	r0, r1
    movs	r3, #128
    lsl	r3, r3, #7
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =REG_SOUNDCNT_X
    movs	r7, #0
    mov	ip, r7
    mov	r1, ip
    strh	r1, [r0, #0]
    add	r0, #56
    ldr	r2, =UnkRam_0300100C
    str	r2, [r0, #0]
    ldr	r5, =UnkRam_03001008
    str	r5, [r0, #4]
    ldr	r4, =0x84400004
    str	r4, [r0, #8]
    ldr	r1, [r0, #8]
    ldr	r1, =REG_DMA1CNT_H
    movs	r7, #136
    lsl	r7, r7, #3
    add	r3, r7, #0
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
    cmp	r6, #0
    beq	.L_skip
    ldr	r0, =UnkRam_030006C8
    str	r0, [r6, #0]
.L_skip:
    ldr	r0, =SoundDriver
    ldr	r2, =SoundDriver_unk_38A
    add	r0, r0, r2
    mov	r3, ip
    strb	r3, [r0, #0]
    ldr	r0, =UnkRam_03001090
    str	r1, [r0, #0]
    ldr	r0, =UnkRam_03001054
    movs	r1, #0
    movs	r3, #127
    movs	r2, #2
.L_loop:
    str	r1, [r0, #0]
    strb	r1, [r0, #8]
    strb	r1, [r0, #10]
    strb	r1, [r0, #16]
    strb	r1, [r0, #11]
    str	r1, [r0, #12]
    str	r1, [r0, #4]
    strb	r3, [r0, #17]
    strb	r3, [r0, #9]
    add	r0, #20
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop
    bl	F_080EF024
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
