.file "movPcLr.S"
.thumb
@ stays asm: libgcc lib1funcs.asm __div0
MovPcLr:
    mov	pc, lr
    .hword 0x0000   @ pad to 4-byte boundary
