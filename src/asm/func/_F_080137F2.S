.file "_F_080137F2.S"
.thumb
    add	r5, #1
    mov	r9, r5
    ldr	r5, [sp, #52]
    add	r5, #1
    mov	r8, r5
    b	F_08013B40
    .hword 0x0000
    asr	r5, r5, #16
    .hword 0x0000   @ pad to 4-byte boundary
