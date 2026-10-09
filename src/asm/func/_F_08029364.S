.file "_F_08029364.S"
.thumb
    ldr	r4, =0x02020630
    ldrh	r0, [r4, #2]
    bl	F_08027500
    movs	r0, #211
    lsl	r0, r0, #2
    add	r4, r4, r0
    b	F_080293A0
    .ltorg
