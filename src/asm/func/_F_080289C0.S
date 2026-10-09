.file "_F_080289C0.S"
.thumb
    ldr	r0, =0x020278A6
    ldr	r4, =0x02020632
    add	r1, r4, #0
    movs	r2, #16
    bl	LoadDataInWordChuncks
    ldr	r0, =0x0000034F
    add	r1, r4, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    ldr	r3, =0x0000034D
    add	r1, r4, r3
    movs	r0, #127
    ldrb	r6, [r1, #0]
    and	r0, r6
    strb	r0, [r1, #0]
    ldr	r0, =0x0000034A
    add	r4, r4, r0
    bl	F_080293A0
    .ltorg
