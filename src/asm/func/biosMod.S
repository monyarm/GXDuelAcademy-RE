.file "biosMod.S"
.thumb
BiosMod:
    swi	6
    add	r0, r1, #0
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
