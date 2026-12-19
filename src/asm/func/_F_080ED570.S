.file "_F_080ED570.S"
.thumb
F_080ED570:
    push	{r4, r5, lr}
    bl	F_080EB7C4
    ldr	r4, =MapScreen
    ldr	r5, =UnkRam_03002ED0
    ldr	r0, [r5, #4]
    ldr	r1, =0xFFFFF880
    add	r0, r0, r1
    movs	r1, #128
    neg	r1, r1
    and	r0, r1
    str	r0, [r4, #0]
    ldr	r0, [r5, #8]
    ldr	r2, =0xFFFFFB00
    add	r0, r0, r2
    and	r0, r1
    str	r0, [r4, #4]
    bl	F_080ED3CC
    ldr	r0, [r4, #0]
    asr	r0, r0, #4
    strh	r0, [r4, #8]
    ldr	r0, [r4, #4]
    asr	r0, r0, #4
    strh	r0, [r4, #10]
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =UnkRam_0200384D - BaseMemoryAddr
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #30
    bl	F_080EC098
    bl	F_080EC1B4
    bl	F_080EC3F4
    bl	F_080ECC54
    bl	F_080ECEE8
    bl	F_080EBB70
    ldr	r1, [r5, #0]
    ldr	r0, =0x0000FCFF
    ldrh	r2, [r1, #12]
    and	r0, r2
    strh	r0, [r1, #12]
    movs	r0, #1
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
