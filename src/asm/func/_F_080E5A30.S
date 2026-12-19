.file "_F_080E5A30.S"
.thumb
F_080E5A30:
    push	{lr}
    ldr	r2, =SaveData
    lsl	r1, r0, #3
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldr	r0, =0x00004B08
    add	r1, r1, r0
    movs	r0, #128
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    ldr	r0, =0xFFFFF87F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, [r1, #0]
    ldr	r2, =0xFFFC07FF
    and	r0, r2
    str	r0, [r1, #0]
    bl	UpdateHeadChecksum
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
