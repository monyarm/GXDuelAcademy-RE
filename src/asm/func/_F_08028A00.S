.file "_F_08028A00.S"
.thumb
    ldr	r4, =0x02020BD4
    ldr	r2, =0xFFFFFA62
    add	r1, r4, r2
    add	r0, r4, #0
    movs	r2, #48
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    bl	F_080277AC
    add	r0, r4, #0
    add	r0, #24
    bl	F_080277AC
    ldr	r3, =0xFFFFFA5C
    add	r0, r4, r3
    add	r2, r4, #0
    add	r2, #60
    movs	r1, #1
    ldrb	r6, [r0, #4]
    and	r1, r6
    ldrb	r0, [r0, #2]
    lsl	r0, r0, #1
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r1, r4, #0
    add	r1, #57
    movs	r0, #0
    strb	r0, [r1, #0]
    ldr	r0, =0xFFFFFDAD
    add	r1, r4, r0
    movs	r0, #8
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =0xFFFFFDA8
    add	r4, r4, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r4, #0]
    and	r0, r6
    bl	F_080293A8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
