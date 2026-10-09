.file "justReturns.S"
.thumb
JustReturns:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
