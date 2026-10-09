.file "_F_08028B80.S"
.thumb
    ldr	r3, =0x000005A4
    add	r4, r6, r3
    add	r1, r6, #6
    add	r0, r4, #0
    movs	r2, #48
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    bl	F_080277AC
    movs	r4, #188
    lsl	r4, r4, #3
    add	r2, r6, r4
    movs	r1, #1
    ldrb	r0, [r6, #4]
    and	r1, r0
    ldrb	r3, [r6, #2]
    lsl	r0, r3, #1
    orr	r0, r1
    strb	r0, [r2, #0]
    sub	r4, #1
    add	r1, r6, r4
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r0, =0x00000351
    add	r1, r6, r0
    movs	r0, #32
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r6, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    b	F_0802938C
    .ltorg
