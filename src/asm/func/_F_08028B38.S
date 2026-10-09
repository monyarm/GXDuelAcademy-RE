.file "_F_08028B38.S"
.thumb
    ldr	r0, =0x00000351
    add	r1, r6, r0
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =0x0000034F
    add	r1, r6, r3
    movs	r0, #127
    ldrb	r4, [r1, #0]
    and	r0, r4
    strb	r0, [r1, #0]
    ldr	r4, =0x0202048C
    add	r1, r6, #2
    add	r0, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    bl	F_080277AC
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r6, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	F_0802938C
    .ltorg
