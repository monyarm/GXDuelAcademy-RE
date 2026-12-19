.file "popFormatStack.S"
.thumb
PopFormatStack:
    add	r2, r0, #0
    ldrh	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip
    sub	r0, #1
    strh	r0, [r1, #0]
    lsl	r1, r0, #2
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    movs	r2, #0
    str	r2, [r1, #0]
    b	.L_return
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
