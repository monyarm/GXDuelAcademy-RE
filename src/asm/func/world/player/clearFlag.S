.file "clearFlag.S"
.thumb
ClearFlag:
    push	{lr}
    lsr	r1, r0, #4
    movs	r2, #15
    and	r2, r0
    ldr	r0, =SaveData
    lsl	r1, r1, #1
    ldr	r3, =SaveData_flags
    add	r0, r0, r3
    add	r1, r1, r0
    movs	r0, #1
    lsl	r0, r2
    ldrh	r2, [r1, #0]
    bic	r2, r0
    add	r0, r2, #0
    strh	r0, [r1, #0]
    bl	UpdateHeadChecksum
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
