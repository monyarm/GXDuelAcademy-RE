.file "justReturns3.S"
.thumb
JustReturns3:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
