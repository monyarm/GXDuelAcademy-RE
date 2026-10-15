.file "_F_0808231C.S"
.thumb
    ldr	r2, =UnkRam_0202B4D0
    ldr	r0, =0xFFFFF00F
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    str	r0, [r2, #0]
    bx	lr
    .ltorg
