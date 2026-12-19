.file "_F_0809DDE8.S"
.thumb
F_0809DDE8:
    push	{lr}
    ldr	r2, =SaveData
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #2
    add	r1, r1, r2
    ldr	r0, =0x00004E9C
    add	r1, r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    bl	UpdateHeadChecksum
    movs	r0, #1
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
