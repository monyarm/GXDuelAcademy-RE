.file "_F_08028868.S"
.thumb
    ldr	r4, =0x020204A4
    add	r1, r6, #2
    add	r0, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    bl	F_080277AC
    add	r0, r4, #0
    sub	r0, #24
    add	r1, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldr	r0, =0xFFFFFE03
    ldrh	r2, [r4, #26]
    and	r0, r2
    strh	r0, [r4, #26]
    movs	r0, #2
    ldrb	r3, [r4, #27]
    orr	r0, r3
    strb	r0, [r4, #27]
    movs	r4, #212
    lsl	r4, r4, #2
    add	r1, r6, r4
    movs	r0, #8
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
    bl	F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
