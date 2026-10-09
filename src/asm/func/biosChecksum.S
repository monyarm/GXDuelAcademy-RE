.file "biosChecksum.S"
.thumb
BiosChecksum:
    swi	12
    bx	lr
