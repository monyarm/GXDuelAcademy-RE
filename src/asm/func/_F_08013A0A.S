.file "_F_08013A0A.S"
.thumb
    add	r5, #1
    mov	r9, r5
    ldr	r4, [sp, #52]
    add	r4, #1
    mov	r8, r4
    b	F_08013B40
    .hword 0x0000
    add	r6, r7, r2
    .hword 0x0000   @ pad to 4-byte boundary
