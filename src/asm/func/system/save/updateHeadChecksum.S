.file "updateHeadChecksum.S"
.thumb
UpdateHeadChecksum:
    push	{lr}
    bl	WriteSaveSignature
    bl	ComputeHeadChecksum
    ldr	r1, =SaveData
    ldr	r2, =SaveData_head_checksum
    add	r1, r1, r2
    strh	r0, [r1, #0]
    pop	{r0}
    bx	r0
    .ltorg
