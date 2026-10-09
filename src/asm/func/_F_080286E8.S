.file "_F_080286E8.S"
.thumb
    ldr	r0, =0x0000034F
    add	r2, r6, r0
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip
    bl	F_0802937E
.L_skip:
    movs	r0, #32
    orr	r0, r1
    strb	r0, [r2, #0]
    bl	F_0802937E
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
F_08028708:
    ldr	r0, =0x020280F0
    add	r1, r6, #2
    movs	r2, #104
    bl	LoadDataInWordChuncks
    bl	F_0806C28C
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r6, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    bl	F_0802938C
    .ltorg
F_0802872C:
    bl	F_0802794C
    ldr	r1, =0x02020630
    movs	r0, #212
    lsl	r0, r0, #2
    add	r2, r1, r0
    movs	r0, #2
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    ldr	r4, =0x000005DC
    add	r2, r1, r4
    movs	r0, #0
    strb	r0, [r2, #0]
    movs	r6, #211
    lsl	r6, r6, #2
    add	r1, r1, r6
    sub	r0, #5
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	F_0802938C
    .ltorg
F_08028760:
    ldr	r4, =0x0202048C
    add	r1, r6, #2
    add	r0, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    bl	F_080277AC
    ldr	r0, =0xFFFFFE03
    ldrh	r3, [r4, #50]
    and	r0, r3
    strh	r0, [r4, #50]
    add	r4, #51
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r4, #0]
    and	r0, r1
    strb	r0, [r4, #0]
    movs	r2, #212
    lsl	r2, r2, #2
    add	r1, r6, r2
    movs	r0, #8
    ldrb	r3, [r1, #0]
    orr	r0, r3
    strb	r0, [r1, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r6, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    bl	F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
F_080287B0:
    ldr	r4, =0x02020630
    ldrh	r1, [r4, #4]
    lsl	r0, r1, #16
    ldrh	r2, [r4, #2]
    orr	r0, r2
    ldrh	r3, [r4, #8]
    lsl	r1, r3, #16
    ldrh	r6, [r4, #6]
    orr	r1, r6
    bl	F_080234F4
    movs	r0, #212
    lsl	r0, r0, #2
    add	r1, r4, r0
    movs	r0, #16
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r3, #211
    lsl	r3, r3, #2
    add	r1, r4, r3
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r1, #0]
    and	r0, r4
    bl	F_0802938C
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
F_080287EC:
    mov	r2, sp
    ldr	r4, =0x02020630
    movs	r1, #1
    ldrb	r6, [r4, #2]
    and	r1, r6
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r1, #63
    ldrh	r6, [r4, #4]
    and	r1, r6
    lsl	r1, r1, #13
    ldr	r0, [sp, #0]
    ldr	r2, =0xFFF81FFF
    and	r0, r2
    orr	r0, r1
    str	r0, [sp, #0]
    mov	r1, sp
    movs	r2, #255
    lsl	r2, r2, #1
    add	r0, r2, #0
    ldrh	r3, [r1, #0]
    orr	r0, r3
    strh	r0, [r1, #0]
    mov	r2, sp
    ldrb	r1, [r2, #1]
    movs	r0, #31
    neg	r0, r0
    and	r0, r1
    strb	r0, [r2, #1]
    mov	r1, sp
    ldrh	r0, [r4, #6]
    strh	r0, [r1, #4]
    ldrh	r0, [r4, #8]
    strh	r0, [r1, #6]
    mov	r0, sp
    bl	F_080277AC
    mov	r0, sp
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, [sp, #0]
    lsl	r1, r1, #13
    lsr	r1, r1, #26
    mov	r3, sp
    mov	r2, sp
    ldrh	r2, [r2, #6]
    lsl	r2, r2, #16
    ldrh	r3, [r3, #4]
    orr	r2, r3
    bl	F_08059478
    bl	F_0802939A
    .ltorg
