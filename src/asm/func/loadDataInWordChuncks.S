.file "loadDataInWordChuncks.S"
.thumb
LoadDataInWordChuncks:
    add	r3, r0, #0
    add	r0, r2, #1
    lsr	r2, r0, #1
    cmp	r2, #0
    beq	.L_return
.L_loop:
    ldrh	r0, [r1, #0]
    strh	r0, [r3, #0]
    add	r1, #2
    add	r3, #2
    sub	r2, #1
    cmp	r2, #0
    bne	.L_loop
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
