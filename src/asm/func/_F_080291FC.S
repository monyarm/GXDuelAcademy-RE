.file "_F_080291FC.S"
.thumb
    ldrh	r0, [r6, #2]
    lsr	r4, r0, #8
    lsl	r0, r0, #24
    lsr	r7, r0, #24
    movs	r0, #1
    sub	r4, r0, r4
    movs	r5, #0
    cmp	r5, r7
    bge	.L_skip
    ldr	r0, =0x02020630
    ldr	r1, =0x00002B08
    mov	r8, r1
    movs	r2, #255
    mov	ip, r2
    add	r6, r0, #4
    ldr	r3, =PlayerDuelData
    ldr	r0, =0x00002A24
    add	r3, r3, r0
    mov	sl, r3
    movs	r1, #1
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #7
    mov	r9, r0
.L_loop:
    ldrh	r1, [r6, #0]
    mov	r0, r8
    mul	r0, r4
    add	r0, r5, r0
    add	r0, sl
    strb	r1, [r0, #0]
    movs	r0, #127
    and	r0, r1
    lsl	r3, r0, #2
    add	r3, r3, r0
    lsl	r3, r3, #4
    movs	r0, #128
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r0, r8
    mul	r0, r1
    add	r3, r3, r0
    ldr	r1, =PlayerDuelData
    add	r3, r3, r1
    movs	r1, #14
    mov	r0, r9
    orr	r0, r1
    mov	r2, ip
    and	r0, r2
    lsl	r0, r0, #12
    ldr	r1, [r3, #48]
    ldr	r2, =0xFFF00FFF
    and	r1, r2
    orr	r1, r0
    str	r1, [r3, #48]
    add	r1, r5, #0
    mov	r0, ip
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0xFFFFF00F
    ldrh	r2, [r3, #50]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #50]
    add	r6, #2
    add	r5, #1
    cmp	r5, r7
    blt	.L_loop
.L_skip:
    ldr	r0, =0x00002B08
    add	r2, r4, #0
    mul	r2, r0
    ldr	r3, =PlayerDuelData
    add	r2, r2, r3
    movs	r1, #31
    and	r1, r7
    lsl	r1, r1, #3
    movs	r0, #7
    ldrb	r4, [r2, #31]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r2, #31]
    lsr	r1, r7, #5
    movs	r0, #3
    add	r2, #32
    and	r1, r0
    sub	r0, #7
    ldrb	r6, [r2, #0]
    and	r0, r6
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =0x0000F036
    bl	F_08026E2C
    ldr	r1, =0x02020630
    ldr	r0, =0x0000034E
    add	r2, r1, r0
    movs	r0, #64
    ldrb	r3, [r2, #0]
    orr	r0, r3
    strb	r0, [r2, #0]
    movs	r4, #211
    lsl	r4, r4, #2
    add	r1, r1, r4
    movs	r0, #5
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    b	F_0802938C
    .ltorg
