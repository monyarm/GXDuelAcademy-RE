.file "_F_08069E06.S"
.thumb
F_08069E06:
    movs	r0, #1
    sub	r0, r0, r7
    ldrh	r2, [r6, #2]
    lsl	r1, r2, #19
    lsr	r1, r1, #24
    ldr	r2, [r6, #0]
    lsl	r2, r2, #11
    lsr	r2, r2, #24
    lsl	r4, r7, #1
    add	r4, r4, r7
    lsl	r4, r4, #3
    add	r3, r6, #0
    add	r3, #20
    add	r3, r4, r3
    ldr	r3, [r3, #0]
    add	r5, r6, #0
    add	r5, #24
    add	r4, r4, r5
    ldr	r4, [r4, #0]
    str	r4, [sp, #0]
F_08069E2E:
    bl	F_0806692C
    ldrb	r0, [r6, #11]
    add	r0, #1
    strb	r0, [r6, #11]
    movs	r0, #0
    b	F_08069E3E
