.file "_F_08028D84.S"
.thumb
    movs	r0, #0
    bl	F_080273EC
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r6, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    b	F_0802938C
