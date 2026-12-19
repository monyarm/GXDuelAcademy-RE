.file "_F_0800B858.S"
.thumb
F_0800B858:
    ldr	r0, =CardListData
    ldr	r1, =CardListData_unk_70BE_0
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
