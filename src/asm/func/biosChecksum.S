.file "biosChecksum.S"
.thumb
BiosChecksum:
    swi	12
F_080F21FA:
    bx	lr
