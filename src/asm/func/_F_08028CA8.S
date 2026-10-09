.file "_F_08028CA8.S"
.thumb
    ldr	r5, =0x02020630
    ldrh	r1, [r5, #2]
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    movs	r2, #213
    lsl	r2, r2, #2
    add	r4, r5, r2
    add	r0, r0, r4
    add	r1, r5, #4
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldrh	r3, [r5, #2]
    lsl	r0, r3, #1
    add	r0, r0, r3
    lsl	r0, r0, #3
    add	r0, r0, r4
    bl	F_080277AC
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r5, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    b	F_0802938C
    .ltorg
