.file "_F_08028BD4.S"
.thumb
    ldr	r5, =0x02020630
    ldrh	r6, [r5, #4]
    lsl	r3, r6, #16
    ldrh	r0, [r5, #8]
    lsl	r6, r0, #16
    ldrh	r1, [r5, #6]
    orr	r6, r1
    add	r4, sp, #24
    ldrh	r2, [r5, #2]
    orr	r3, r2
    ldrb	r0, [r5, #2]
    lsl	r1, r0, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    lsr	r1, r3, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    movs	r1, #240
    lsl	r1, r1, #17
    and	r1, r3
    lsr	r1, r1, #20
    ldrb	r2, [r4, #1]
    movs	r0, #31
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #1]
    ldrb	r1, [r4, #2]
    movs	r0, #9
    neg	r0, r0
    and	r0, r1
    movs	r1, #17
    neg	r1, r1
    and	r0, r1
    strb	r0, [r4, #2]
    movs	r0, #252
    lsl	r0, r0, #23
    and	r3, r0
    lsr	r3, r3, #12
    ldr	r0, [sp, #24]
    ldr	r1, =0xFFF81FFF
    and	r0, r1
    orr	r0, r3
    str	r0, [sp, #24]
    strh	r6, [r4, #4]
    lsr	r6, r6, #16
    strh	r6, [r4, #6]
    add	r0, r4, #0
    bl	F_080277AC
    ldrb	r3, [r4, #0]
    lsl	r0, r3, #31
    lsr	r0, r0, #31
    ldr	r1, [sp, #24]
    lsl	r1, r1, #13
    lsr	r1, r1, #26
    ldrh	r6, [r4, #6]
    lsl	r2, r6, #16
    ldrh	r3, [r4, #4]
    orr	r2, r3
    bl	F_08059478
    ldrb	r6, [r4, #0]
    lsl	r0, r6, #31
    ldr	r1, [sp, #24]
    lsl	r1, r1, #13
    lsr	r1, r1, #26
    lsl	r1, r1, #25
    orr	r0, r1
    ldrb	r1, [r4, #1]
    lsl	r1, r1, #27
    lsr	r1, r1, #28
    lsl	r1, r1, #21
    orr	r0, r1
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    orr	r0, r1
    ldrh	r3, [r4, #6]
    lsl	r1, r3, #16
    ldrh	r4, [r4, #4]
    orr	r1, r4
    bl	F_080234F4
    movs	r4, #211
    lsl	r4, r4, #2
    add	r5, r5, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r5, #0]
    and	r0, r6
    b	F_08028D5A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
