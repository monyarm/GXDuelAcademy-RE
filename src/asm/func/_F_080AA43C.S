.file "_F_080AA43C.S"
.thumb
    push	{lr}
    bl	F_080E254C
    movs	r0, #192
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #9
    bl	FastClearMemory
    movs	r0, #224
    lsl	r0, r0, #19
    movs	r1, #128
    lsl	r1, r1, #3
    bl	FastClearMemory
    bl	BgResetOffsets
    bl	F_080E254C
    ldr	r0, =0x0202B560
    bl	F_080E137C
    ldr	r0, =0x0202B120
    bl	F_080E3ED8
    bl	F_080E27CC
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, =0x03000040
    movs	r1, #186
    lsl	r1, r1, #1
    add	r0, r0, r1
    movs	r1, #1
    strh	r1, [r0, #0]
    ldr	r1, =0x04000008
    movs	r0, #7
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00000105
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x0000020A
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    add	r2, #254
    add	r0, r2, #0
    strh	r0, [r1, #0]
    bl	F_080AA280
    ldr	r0, =0x080000AE
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip
    bl	F_080A9D9C
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r1, =0x0400001E
    movs	r0, #248
    strh	r0, [r1, #0]
    bl	F_080A96A0
.L_skip_2:
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #248
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
