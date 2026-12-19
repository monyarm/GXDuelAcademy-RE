.file "div0.S"
.thumb
@ stays asm: libgcc lib1funcs.asm __div0
__div0:
    mov	pc, lr
    .hword 0x0000   @ pad to 4-byte boundary
