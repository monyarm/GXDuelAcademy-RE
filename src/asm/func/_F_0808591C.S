.file "_F_0808591C.S"
.thumb
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #127
    and	r0, r1
    sub	r0, #100
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #26
    bhi	.L_return
    ldr	r1, =UnkRam_0200A240
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
