.file "fastClearMemory.S"
.thumb
FastClearMemory:
    add	r2, r0, #0
    add	r0, r1, #1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r1, r0, #1
    cmp	r1, #0
    beq	.L_return
    movs	r0, #0
.L_loop:
    strh	r0, [r2, #0]
    add	r2, #2
    sub	r1, #1
    cmp	r1, #0
    bne	.L_loop
.L_return:
    bx	lr
