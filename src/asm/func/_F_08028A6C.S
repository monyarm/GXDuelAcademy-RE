.file "_F_08028A6C.S"
.thumb
    ldr	r4, =0x02020630
    ldr	r0, =0x00000351
    add	r1, r4, r0
    movs	r0, #16
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =0x0000034F
    add	r1, r4, r3
    movs	r0, #127
    ldrb	r6, [r1, #0]
    and	r0, r6
    strb	r0, [r1, #0]
    ldr	r5, =0x0202048C
    add	r1, r4, #2
    add	r0, r5, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    add	r0, r5, #0
    bl	F_080277AC
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    sub	r1, r1, r0
    movs	r0, #1
    and	r1, r0
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
    movs	r0, #211
    lsl	r0, r0, #2
    add	r4, r4, r0
    bl	F_080293A0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
