.file "movPcLr.S"
.thumb
MovPcLr:
    mov	pc, lr
    .hword 0x0000   @ pad to 4-byte boundary
