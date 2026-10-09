.file "_F_080288C0.S"
.thumb
    ldr	r1, =0x0201FD00
    ldr	r2, =0x0000078C
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    lsl	r4, r0, #25
    movs	r0, #128
    lsl	r0, r0, #24
    orr	r4, r0
    ldr	r3, =0x0000078D
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    lsl	r0, r0, #21
    orr	r4, r0
    ldrh	r2, [r6, #2]
    add	r0, r2, #0
    add	r5, r1, #0
    cmp	r0, #255
    beq	.L_skip
    movs	r0, #128
    add	r1, r0, #0
    and	r1, r2
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r6, ip
    sub	r1, r6, r1
    and	r1, r6
    lsl	r3, r1, #7
    and	r3, r0
    movs	r0, #127
    and	r0, r2
    orr	r3, r0
    orr	r3, r4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    add	r3, r4, #0
    orr	r3, r0
.L_skip_2:
    movs	r0, #242
    lsl	r0, r0, #3
    add	r2, r5, r0
    ldr	r1, =0x00000792
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #16
    ldrh	r2, [r2, #0]
    orr	r1, r2
    add	r0, r3, #0
    bl	F_080234F4
    ldr	r2, =0x000007A4
    add	r0, r5, r2
    ldr	r3, =0x0000078C
    add	r1, r5, r3
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldr	r2, =0x02020630
    movs	r4, #212
    lsl	r4, r4, #2
    add	r1, r2, r4
    movs	r0, #16
    ldrb	r6, [r1, #0]
    orr	r0, r6
    strb	r0, [r1, #0]
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r2, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	F_0802938C
    .ltorg
F_08028974:
    ldrh	r3, [r6, #4]
    lsl	r1, r3, #16
    ldrh	r4, [r6, #2]
    orr	r1, r4
    add	r0, r1, #0
    bl	F_080234F4
    movs	r0, #211
    lsl	r0, r0, #2
    add	r1, r6, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    bl	F_0802938C
