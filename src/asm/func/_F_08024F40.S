.file "_F_08024F40.S"
.thumb
    orr	r0, r1
    strb	r0, [r4, #0]
    bl	F_08023F06
    lsl	r4, r0, #21
    .hword 0x0000   @ pad to 4-byte boundary
