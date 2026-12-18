.file "_F_0802775C.S"
.thumb
F_0802775C:
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    lsl	r0, r2, #24
    lsr	r0, r0, #24
    cmp	r0, #255
    beq	.L_skip
    movs	r1, #128
    add	r0, r2, #0
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    movs	r1, #1
    eor	r0, r1
    lsl	r3, r0, #7
    movs	r1, #127
    add	r0, r2, #0
    and	r0, r1
    orr	r3, r0
    b	.L_skip_2
.L_skip:
    movs	r3, #255
.L_skip_2:
    lsr	r2, r2, #8
    cmp	r2, #255
    beq	.L_skip_3
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    movs	r1, #1
    eor	r0, r1
    lsl	r0, r0, #7
    movs	r1, #127
    and	r2, r1
    orr	r0, r2
    lsl	r0, r0, #8
    b	.L_skip_4
.L_skip_3:
    movs	r0, #255
    lsl	r0, r0, #8
.L_skip_4:
    orr	r0, r3
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
