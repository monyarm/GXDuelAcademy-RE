.file "justReturnsToo.S"
.thumb
JustReturnsToo:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
